import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/live_stream_bloc.dart';
import '../bloc/live_stream_event.dart';
import '../bloc/live_stream_state.dart';
import '../bloc/webrtc_bloc.dart';
import '../bloc/webrtc_event.dart';
import 'live_stream_broadcasting_page.dart';

/// Create Live Stream Page
/// 
/// Form to create a new live stream
class CreateLiveStreamPage extends StatefulWidget {
  const CreateLiveStreamPage({super.key});

  @override
  State<CreateLiveStreamPage> createState() => _CreateLiveStreamPageState();
}

class _CreateLiveStreamPageState extends State<CreateLiveStreamPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Live Stream'),
      ),
      body: BlocConsumer<LiveStreamBloc, LiveStreamState>(
        listener: (context, state) {
          if (state is LiveStreamLoading) {
            setState(() => _isLoading = true);
          } else {
            setState(() => _isLoading = false);
          }

          if (state is LiveStreamCreated) {
            // Initialize WebRTC
            context.read<WebRTCBloc>().add(const InitializeWebRTCEvent());

            // Navigate to broadcasting page
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => LiveStreamBroadcastingPage(
                  liveStream: state.liveStream,
                ),
              ),
            );
          }

          if (state is LiveStreamError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Title Field
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      hintText: 'Enter your live stream title',
                      border: OutlineInputBorder(),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a title';
                      }
                      if (value.trim().length < 3) {
                        return 'Title must be at least 3 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Description Field
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description (Optional)',
                      hintText: 'Describe your live stream',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 4,
                    maxLength: 500,
                  ),
                  const SizedBox(height: 32),

                  // Create Button
                  ElevatedButton(
                    onPressed: _isLoading ? null : _onCreatePressed,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            'Create Live Stream',
                            style: TextStyle(fontSize: 16),
                          ),
                  ),

                  const SizedBox(height: 16),

                  // Info card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Stream Configuration',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text('• Resolution: 1080p (1920x1080)'),
                          Text('• Frame Rate: 60 FPS'),
                          Text('• Bitrate: 6000 kbps'),
                          Text('• Codec: H.264 / Opus'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _onCreatePressed() {
    if (_formKey.currentState!.validate()) {
      context.read<LiveStreamBloc>().add(
            CreateLiveStreamEvent(
              title: _titleController.text.trim(),
              description: _descriptionController.text.trim().isNotEmpty
                  ? _descriptionController.text.trim()
                  : null,
            ),
          );
    }
  }
}
