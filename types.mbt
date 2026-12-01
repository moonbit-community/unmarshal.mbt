///|
/// OCaml Marshal header structure (20 bytes total)
/// 
/// Contains metadata about the marshaled data including magic number for
/// format validation, data length, and platform-specific size information.
/// 
#derive(Debug, Eq, ToJson)
pub(all) struct MarshalHeader {
  /// Format identifier (0x8495A6BE or 0x8495A6BF)  
  magic : UInt32
  /// Length of data section (excluding 20-byte header)
  data_len : Int32
  /// Number of objects that can be shared/referenced
  num_objects : Int32
  /// Size of integers/pointers on 32-bit platforms
  size_32 : Int32
  /// Size of integers/pointers on 64-bit platforms
  size_64 : Int32
}

///|
#deprecated
pub extend MarshalHeader with @debug.Debug::{to_repr}

///|
#deprecated
pub extend MarshalHeader with Eq::{not_equal, equal}

///|
#deprecated
pub extend MarshalHeader with ToJson::{to_json}

///|
/// Represents all possible OCaml values that can be unmarshaled
/// 
/// This enum covers the complete range of OCaml data types that can be
/// serialized with the Marshal module. Each variant corresponds to specific
/// OCaml runtime representations.
/// 
/// ## Variants
/// 
#derive(Debug, Eq, ToJson, Hash)
pub(all) enum MarshalValue {
  /// OCaml integers (31-bit on 32-bit, 63-bit on 64-bit platforms)  
  MInt(Int32)
  /// OCaml strings with UTF-8 encoding
  MString(Bytes) // OCaml string is Bytes
  /// OCaml floats (IEEE 754 double precision)  
  MFloat(Double)
  /// OCaml float arrays
  MDoubleArray(Array[Double])
  /// - `MBlock(Int, Array[MarshalValue])`: Structured data with tag and fields
  /// - Used for tuples, records, variants, lists, arrays
  /// - Tag indicates the specific OCaml constructor or structure type
  MBlock(tag~ : Int32, Array[MarshalValue]) // tag, fields
  /// User-defined serializable objects (PLANNED)
  MCustom(String, Bytes) // Custom blocks (not yet implemented)
  /// Reference to shared object by index (PLANNED)
  /// ## Sharing System
  /// Objects are automatically registered in a shared object table during parsing
  /// to handle OCaml's object sharing and cyclic reference support.
  // MShared(Int) // Shared reference (currently resolved immediately during decoding)
}

///|
#deprecated
pub extend MarshalValue with @debug.Debug::{to_repr}

///|
#deprecated
pub extend MarshalValue with Eq::{not_equal, equal}

///|
#deprecated
pub extend MarshalValue with ToJson::{to_json}

///|
#deprecated
pub extend MarshalValue with Hash::{hash, hash_combine}

///|
pub impl Show for MarshalHeader with fn output(self, logger) {
  logger.write_string(
    @debug.render(@debug.Debug::to_repr(self), max_depth=2147483647),
  )
}

///|
#deprecated
pub extend MarshalHeader with Show::{to_string, output}

///|
pub impl Show for MarshalValue with fn output(self, logger) {
  logger.write_string(
    @debug.render(@debug.Debug::to_repr(self), max_depth=2147483647),
  )
}

///|
#deprecated
pub extend MarshalValue with Show::{to_string, output}
