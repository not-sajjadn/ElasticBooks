using System;
using System.Collections.Generic;
using System.Text;

namespace ElasticBooks.Application.Common
{    
    public sealed class NotFoundException(string message) : Exception(message);
    public sealed class ValidationException(string message) : Exception(message); 
}
