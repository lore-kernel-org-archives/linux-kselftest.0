Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976430;
	b=jqq7AaicrFCzDwfIVPMqBKqTdRD7eQikKFktBy8T+Dywkkv3y0LQjAOe3nmC9O1+CG++
	 sNJEItbRdEZX1YXlJlrI2y0n3pP9ofgXgYHRYaDCeXsUwFlGxycFCTIWjwTYcPtBpH1ot
	 BX1EBOrPIMT3LEqUhWN4YG4l4eULVYwqaCOjgepbkVC7aNY11uhd5N+akBUCCh6p1KWcq
	 8dvOq0zPhbVNc9KnZHgQArGUxUzGzcX4r7p329EK8H8zhLXGe6RtXiIHRZ4In5WuFF4vr
	 xiEnEHk4OYn5u9Bz3L5CDXECRIqHbSunkonQpXCQl85ON6C+GwHIOy+4jsdL6+xw42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976430;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mJ/io50svdbAVn3oORMT+4oFqaliGFh5zqEB/AEUixM=;
	b=JQzaFNPgamVGG3kifZrRq9weAWdUg5zyvM1f2P8OdWZTJFzJCwxQIj9NJX6lzT1Z6426
	 f8S7MdB+qhsSw19hF7FFlBWcUnrSlhOrAVluqjVcyoFBC2+6Bqen23KAunYsEk/c+cgqN
	 UDq5IUQ00xwnAUi3F9nnwvgq7904HNUGcichGVPD2VPI1UftrPs1F8p5Unu3OvV2WHOjw
	 sALWrAk4+n7ClpdcERE3vOU/QQ+3lDtPr+ZgkNbgLGNmvFNTGGHO+4Js6akreMIw/68wX
	 fazQkQ8n04MBI370KpeuW6eLij0O5pSUORMWxBKX5foF6ISCdQ1eNeoqCv399KS7sTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=YezzMmlm;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70889606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70889606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=YezzMmlm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797976426; x=1798235626;
	bh=mJ/io50svdbAVn3oORMT+4oFqaliGFh5zqEB/AEUixM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=YezzMmlmI5TEz4j/pDSPASLucKuOKpOGdwbD8ayb1/865eAb9FvAiZCY9ZwBsKcWl
	 uMJmyRTMoRSKKC2davjPtDs/Pe/m2g6IntT2s5ofEVuFOGmjVFtwzTg0bbyv4Zmgvg
	 cEOp2oCr6K7UIKpp9BMHVSQrYiWqS21FGEKhvpgGSCU2QDmbl0X5X5IOx43C81kdC9
	 PFaRzs3jrZ/4iWeSNdwQOGQeBuTGja5rXfKlwGdvCEyVXIWWo5RZtfn1NA/9rNilK4
	 L9nYEX93yQTl+gr+opMxAEtGMHJEmRmG86MHh4F5TJ4g5dBqQw7911OlYG7v8PbC2P
	 VXGaKLufYZxYA==
Date: Tue, 22 Dec 2026 21:53:40 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: [PATCH net v2 1/2] ipv6: ping: validate flowlabel ownership
Message-ID: <1797976411.203628.10527506025691342066-1@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 632191866c2beffb4a70126154e656c48ae161f3
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Unlike UDPv6, ping_v6_sendmsg() does not validate flowlabels supplied
through sin6_flowinfo in the sendmsg sockaddr or an IPV6_FLOWINFO cmsg.
A ping socket can therefore transmit packets carrying a flowlabel
allocated exclusively to another socket.

Validate flowlabels supplied through the sendmsg sockaddr or ancillary
data with fl6_sock_lookup() after ip6_datagram_send_ctl(), returning
-EINVAL on lookup errors. Leave connected sends without a sockaddr or
ancillary data unchanged, relying on the connect-time validation in
ip6_datagram_dst_update(), as UDPv6 does.

Keep the flowlabel reference for the duration of the send path and
release it on both the normal and error paths. Dropping the reference
before the payload copy completes allows ip6_fl_gc() to free the label
and another socket to allocate it with IPV6_FL_S_EXCL while the send is
blocked.

Narrow the stale comment above ipc6.opt =3D NULL to txoptions, since flow
information from the cmsg is applied through ip6_make_flowinfo().

Found during an LLM-assisted code review. Reproduced on v7.4-rc7
and net/main (a229aea7c95a) with one socket owning an exclusive
flowlabel and a separate ping socket sending with both IPV6_FLOWINFO
and sin6_flowinfo.

On the unpatched kernels, AF_PACKET captured ICMPv6 echo requests
carrying the unowned flowlabel. UDPv6 rejected both sends with EINVAL.

With the fix applied, both ping sends failed with EINVAL. Sends
without an explicit flowlabel and plain connected sends succeeded.
The regression tests in the following patch also passed.

Fixes: e6652a8ef3e6 ("net: ping6: Fix ping -6 with interface name")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v2:
- Keep the flowlabel reference for the duration of the send path and
  release it on the normal and error paths.
- Limit the ownership check to sockaddr/cmsg paths so connected sends
  without a message-supplied flowlabel keep UDPv6 behavior.
- Narrow the stale comment about flowinfo to txoptions.
- Rebase onto net/main (a229aea7c95a).

v1: https://lore.kernel.org/netdev/179752922044.186053.14700198201617141523=
@proton.me/

 net/ipv6/ping.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/ping.c b/net/ipv6/ping.c
index 6e90d0bf9..44d07bc10 100644
--- a/net/ipv6/ping.c
+++ b/net/ipv6/ping.c
@@ -72,6 +72,7 @@ static int ping_v6_sendmsg(struct sock *sk, struct msghdr=
 *msg, size_t len)
 =09struct rt6_info *rt;
 =09struct pingfakehdr pfh;
 =09struct ipcm6_cookie ipc6;
+=09struct ip6_flowlabel *flowlabel =3D NULL;
=20
 =09err =3D ping_common_sendmsg(AF_INET6, msg, len, &user_icmph,
 =09=09=09=09  sizeof(user_icmph));
@@ -131,12 +132,19 @@ static int ping_v6_sendmsg(struct sock *sk, struct ms=
ghdr *msg, size_t len)
 =09=09if (err < 0)
 =09=09=09return err;
=20
-=09=09/* Changes to txoptions and flow info are not implemented, yet.
+=09=09/* Changes to txoptions are not implemented, yet.
 =09=09 * Drop the options.
 =09=09 */
 =09=09ipc6.opt =3D NULL;
 =09}
=20
+=09if ((msg->msg_name || msg->msg_controllen) &&
+=09    (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
+=09=09flowlabel =3D fl6_sock_lookup(sk, fl6.flowlabel);
+=09=09if (IS_ERR(flowlabel))
+=09=09=09return -EINVAL;
+=09}
+
 =09fl6.flowi6_proto =3D IPPROTO_ICMPV6;
 =09fl6.saddr =3D np->saddr;
 =09fl6.daddr =3D *daddr;
@@ -149,8 +157,10 @@ static int ping_v6_sendmsg(struct sock *sk, struct msg=
hdr *msg, size_t len)
 =09fl6.flowlabel =3D ip6_make_flowinfo(ipc6.tclass, fl6.flowlabel);
=20
 =09dst =3D ip6_sk_dst_lookup_flow(sk, &fl6, daddr, false);
-=09if (IS_ERR(dst))
-=09=09return PTR_ERR(dst);
+=09if (IS_ERR(dst)) {
+=09=09err =3D PTR_ERR(dst);
+=09=09goto out;
+=09}
 =09rt =3D dst_rt6_info(dst);
=20
 =09if (!fl6.flowi6_oif && ipv6_addr_is_multicast(&fl6.daddr))
@@ -187,6 +197,8 @@ static int ping_v6_sendmsg(struct sock *sk, struct msgh=
dr *msg, size_t len)
=20
 =09dst_release(dst);
=20
+out:
+=09fl6_sock_release(flowlabel);
 =09if (err)
 =09=09return err;
=20

base-commit: a229aea7c95a285039e8eac09ef748077a67a9d0
--=20
2.56.1



