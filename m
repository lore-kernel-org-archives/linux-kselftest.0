Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868352;
	b=y+yMpbQzKvUF3pVgKoSg51mhwX/TKZyjshedUuirzuxfwlcLrcXWuKtO81lZB34YIRLL
	 9D6YmE37tS1ZhEqle1cv6cZwdiqKo8gqBmQaMyrUdZ7xSqVKBaEyCG7Lw7DEKz+s2HG8y
	 Jk4Iy0zAk9uPBRB2tXeEfV0rj+eb+0dtwjIDjVeAaRY+COJ3DcazHGP/JJmyOHdkOMmP5
	 g5CcdTsUUyz/J2Y3dR+zWCLZiGZcsOysAfMXoEQojuD2IVDgCjHFffEK2UIzY6iggemER
	 Csl28U06q3SIAvxRFxpnFfAnK72jJhAYcQCMJY0CvNGi4j/eJcThTKgSglehTL8hyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868352;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bn/ZaCSKVh7LO+2K5qEdEvR0hEerZLJ/egIKIi3nQdw=;
	b=0lvVJUsEWDpRJz0w53m4F14ufIJrqKSmRqihWHYakzpkf29joyN0VBJRsAlUxZfErAap
	 wcqn37C7dQEq8Dwp4Q6dQKIwvOrGTbHGEsm7dki015sac0ufK/Mn1A5jh/d4VAu2N8Tzw
	 WwqLDx1QfVYfdaGSw9IKnXbe5OP1tpOqudui/yOzyGeD5JDnphyxhgfeKdR1TCJRezuhd
	 iveXhhmSj7qe9xt2N8BKITjRhSTf20nU7MOODZhF1G0KB6P+GVTqIO83j1uulFfJSClI7
	 oXGFJCyC3qnt2EMFkJ9ZelngAzh9OoHwCK6Lg885izppoqqELmG5kYnVKoPVbNcoIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uUbc+wy9;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02184606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 02:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02184606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uUbc+wy9
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vG9Ftt76RZKpTdGCKEDDuZf6R1u4ZyulfG1l4Gg1NkM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796868349; v=1; x=1797473149;
 b=uUbc+wy9OSvXo09+TIS4wQhdchlzJwT0QXRZlpqSvphb89lmn4M53f/m9xHT55hrwPy2waht
 7XjB5W9bVjhFrktaQYCDRHovouvIyYHokLcSPWrRhQcg6ugedYSEPU+Ne84SVU9CQlMkZWWRHBL
 m0cAiCIfHMBUfzT8IXofIHDY=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 41257967eda10627;
	Thu, 10 Dec 2026 02:05:49 +0000
X-Mizu-Trace-ID: 41257967eda10627
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 10:05:39 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: net: test address dumps when a
 device goes away
Message-ID: <axoI8y8kjEuwTJIT@fedora>
References: <20261209072757.564319-1-yuyanghuang@google.com>
 <20261209072757.564319-3-yuyanghuang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209072757.564319-3-yuyanghuang@google.com>

On Wed, Dec 09, 2026 at 04:27:57PM +0900, Yuyang Huang wrote:
> Put 1000 addresses on dummy1 so an RTM_GETADDR dump takes more than
> two rounds. Delete dummy1 between two recv() calls on a raw netlink
> socket, while the dump is still in dummy1. Check that the address of
> dummy2 is still returned. Test both IPv4 and IPv6.
> 
> Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
> ---
>  tools/testing/selftests/net/rtnetlink.py | 83 ++++++++++++++++++++++++
>  1 file changed, 83 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/rtnetlink.py b/tools/testing/selftests/net/rtnetlink.py
> index 5534ade056a5..0228057bcbee 100755
> --- a/tools/testing/selftests/net/rtnetlink.py
> +++ b/tools/testing/selftests/net/rtnetlink.py
> @@ -1,8 +1,10 @@
>  #!/usr/bin/env python3
>  # SPDX-License-Identifier: GPL-2.0
>  
> +import os
>  import socket
>  import struct
> +import tempfile
>  import time
>  from lib.py import bkg, ip, ksft_exit, ksft_run, ksft_eq, ksft_ge, ksft_true, KsftSkipEx
>  from lib.py import ksft_in, ksft_not_in, ksft_not_none
> @@ -18,6 +20,12 @@ ETH_TEST_MULTICAST = bytes.fromhex(ETH_TEST_MULTICAST_STR.replace(':', ''))
>  ETH_PEER_MULTICAST_STR = '01:00:5e:02:02:02'
>  ETH_PEER_MULTICAST = bytes.fromhex(ETH_PEER_MULTICAST_STR.replace(':', ''))
>  
> +NLMSG_ERROR = 2
> +NLMSG_DONE = 3
> +RTM_GETADDR = 22
> +NLM_F_REQUEST = 0x1
> +NLM_F_DUMP = 0x300
> +
>  
>  def _users_for(rtnl: RtnlAddrFamily, family: int, grp: bytes, ifindex: int):
>      """Return mc-users for grp on ifindex, or 0 if absent."""
> @@ -173,6 +181,80 @@ def dump_mcaddr_l2_check() -> None:
>                      "target-netnsid did not dump the peer device")
>  
>  
> +def _dump_addr_ifindexes(family: int, after_round) -> list[int]:
> +    """
> +    RTM_GETADDR dump on a raw socket, so that after_round() runs between
> +    two rounds. Return the ifindex of each address.
> +    """
> +
> +    ifindexes = []
> +    with socket.socket(socket.AF_NETLINK, socket.SOCK_RAW,
> +                       socket.NETLINK_ROUTE) as sock:
> +        sock.send(struct.pack("=LHHLLB3xI", 16 + 8, RTM_GETADDR,
> +                              NLM_F_REQUEST | NLM_F_DUMP, 1, 0, family, 0))
> +        while True:
> +            buf = sock.recv(65536)
> +            off = 0
> +            while off < len(buf):
> +                length, msg_type = struct.unpack_from("=LH", buf, off)
> +                if msg_type in (NLMSG_DONE, NLMSG_ERROR):
> +                    err = struct.unpack_from("=i", buf, off + 16)[0]
> +                    if err < 0:
> +                        raise OSError(-err, os.strerror(-err))
> +                    return ifindexes
> +                # ifa_index of the ifaddrmsg after the 16 byte nlmsghdr
> +                ifindexes.append(struct.unpack_from("=I", buf, off + 20)[0])
> +                off += (length + 3) & ~3
> +            after_round(ifindexes[-1])
> +
> +
> +def _addr_dump_unregister(family: int, addrs: list[str], addr2: str) -> None:
> +    with NetNS() as ns, NetNSEnter(str(ns)):
> +        ip("link add name dummy1 type dummy")
> +        ip("link add name dummy2 type dummy")
> +        idx1 = socket.if_nametoindex("dummy1")
> +        idx2 = socket.if_nametoindex("dummy2")
> +        with tempfile.NamedTemporaryFile("w", encoding="utf-8") as f:
> +            f.writelines(f"addr add {addr} dev dummy1\n" for addr in addrs)
> +            f.flush()
> +            ip(f"-batch {f.name}")
> +        ip(f"addr add {addr2} dev dummy2")
> +
> +        deleted = False
> +
> +        def del_dummy1(last_ifindex):
> +            nonlocal deleted
> +            # The next round is queued before recv() returns, so dummy1
> +            # needs more addresses than the first two rounds can hold.
> +            if last_ifindex == idx1 and not deleted:
> +                ip("link del dummy1")
> +                deleted = True
> +
> +        ifindexes = _dump_addr_ifindexes(family, del_dummy1)
> +        ksft_true(deleted, "dump did not stop in dummy1")
> +        ksft_eq(ifindexes.count(idx2), 1, "dump skipped the dummy2 address")
> +
> +
> +def dump_addr_unregister_check() -> None:
> +    """
> +    Delete the device an IPv4 address dump stopped in. The dump must still
> +    return the address of the next device.
> +    """
> +
> +    addrs = [f"10.1.{i // 256}.{i % 256}/32" for i in range(1000)]
> +    _addr_dump_unregister(socket.AF_INET, addrs, "10.2.0.1/24")
> +
> +
> +def dump_addr6_unregister_check() -> None:
> +    """
> +    Delete the device an IPv6 address dump stopped in. The dump must still
> +    return the address of the next device.
> +    """
> +
> +    addrs = [f"2001:db8:1::{i:x}/128 nodad" for i in range(1000)]
> +    _addr_dump_unregister(socket.AF_INET6, addrs, "2001:db8:2::1/64 nodad")
> +
> +
>  def ipv4_devconf_notify() -> None:
>      """
>      Configure an interface and set ipv4-devconf values through netlink
> @@ -493,6 +575,7 @@ def ipv6_verify_inter_scope_addr_order() -> None:
>  
>  def main() -> None:
>      ksft_run([dump_mcaddr_check, dump_mcaddr6_check, dump_mcaddr_l2_check,
> +              dump_addr_unregister_check, dump_addr6_unregister_check,
>                ipv4_devconf_notify,
>                ipv6_route_del_reason_expired,
>                ipv6_route_del_reason_ra_withdrawn,
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

Tested-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
