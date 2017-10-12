#CoreFoundation.framework
##nothing
# Notes

After a review of this file, there is nothing that needs to be bound
for the iOS 11.0 beta.   

The changes change the style of macros used to declare in which 
version a particular API was introduced, copyright notices and a handful
of constants in CFURL that we do not surface in CoreFoundation (they
are instead surfaced in Foundation).

Alex Soto: As Miguel said, did a second pass on this also for tvOS/macOS/watchOS
and there was nothing we needed or wasn't surfaced on Foundation already, they
just standarized availability information and copyrights notices. Also some
enum additions that we already have bound in foundation or in enums that we do not bind.