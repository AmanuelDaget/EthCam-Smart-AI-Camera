import 'dart:typed_data';

class BufferEntry {
  final Uint8List jpegBytes;
  final double score;
  BufferEntry(this.jpegBytes, this.score);
}

class RollingCaptureBuffer {
  final int capacity;
  final List<BufferEntry> _buffer = [];
  RollingCaptureBuffer({this.capacity = 60});

  void push(BufferEntry entry) {
    if (_buffer.length >= capacity) _buffer.removeAt(0);
    _buffer.add(entry);
  }

  BufferEntry? bestFrame() {
    if (_buffer.isEmpty) return null;
    return _buffer.reduce((a, b) => a.score > b.score ? a : b);
  }

  void clear() => _buffer.clear();
}