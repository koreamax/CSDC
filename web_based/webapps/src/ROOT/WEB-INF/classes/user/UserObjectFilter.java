package user;

import java.io.ObjectInputFilter;
import java.io.ObjectInputFilter.FilterInfo;

public class UserObjectFilter {
    static ObjectInputFilter.Status classFilter(FilterInfo info) {
        Class<?> serialClass = info.serialClass();
        if (serialClass != null) {
            return !(serialClass.getName().equals("user.User"))
                ? ObjectInputFilter.Status.REJECTED
                : ObjectInputFilter.Status.ALLOWED;
        }
        return ObjectInputFilter.Status.UNDECIDED; 
    }   
}
