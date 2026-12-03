   #!/bin/bash
   check_ip() {
     host="$1"; ip="$2"; dns="$3"
     if dig +short "$host" @"$dns" | grep -qx "$ip"; then
       echo "OK: $host <-> $ip"
     else
       echo "NEPOTRIVIRE: $host $ip"
     fi
   }

   DNS="${1:-8.8.8.8}"
   while read -r ip name rest; do
     [[ -z "$ip" || "$ip" == \#* ]] && continue
     check_ip "$name" "$ip" "$DNS"
   done < /etc/hosts
echo "student A: Anamaria Vintila"
