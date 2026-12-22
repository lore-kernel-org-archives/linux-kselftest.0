Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976437;
	b=0y1G6mD1gySdQMjOWyuKS0l4t1Ie8Q0YEhbJb6DJuAPGG4h0oDoMIJpZfLFE6m879maj
	 WdmcJlnM3X9ALhUG7fsMGHA1TiqljUAw+aRG556S5mnDjBM27IBHHYQNHq4XYO15Azq63
	 NQERACG+DwUkAyDoSIdN3Hkm9x3oZt99MZVw+q1S55knXg9h2CFvYDNQGbNxGHP2M85A+
	 Ig/dFJEWIQ9fdkqeknpcRQWbiAS56aUBKbV74YXzwC4tYg2kOhBMtHsaXVf/raRv12AiW
	 PB4kdQ3ywxF6HkLS6ER7wTHx0necugsMA6srMWjTPCKbD+f7LZkLbdlffkwaZP0J7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976437;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YRrNLmWXdSXDiA59qkWUAl4ThtYZ+K/7P2Ld3tcaYpk=;
	b=POd957jooLr+273E4Wb0BZAQYBv4ZQK6gRs7AFHCUGKctkhlbOUCwKePHndE3GEvKk/v
	 A4Bnexmo2yVYeBTrI2dPSEpzDyQ8IBHgeQA/SEqDRdDpDDwIO4Wcro6lCs2r/nhKAeVY7
	 I2474IfVa9GniheXj3s1XCiTDLrLnYJsQbz8DBEDieSDu7VQQd3YK6UAu8/y1yE/EzsF4
	 CAGUkDftfuPT7GeYX3uWzzVBtjrFIbItZX4HejmlRJxmxHafALdYWKUQ34AJn3mMyp26I
	 hw2VLTd1CnNlljKSbkeSfeX6Nf6+CS17QkcJpd0Z8PCmjldqbk/A9gxD1ZYgkoULhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GoJfchcA;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335F3606A33C
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335F3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GoJfchcA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797976435; x=1798235635;
	bh=YRrNLmWXdSXDiA59qkWUAl4ThtYZ+K/7P2Ld3tcaYpk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GoJfchcAcPnLlq9zBupggy9LdGaeTx5hjCOydVaOBJp0ENG9ES9VDrcq6Dk5pBgwt
	 bXvpsTafTph76pCUQLKWPspDo682LNdYFJEVXr16y55uO6b5qSvuVOILzE/Yuc6InW
	 0kN1hlmTowSyyi5H1vfk5Dw1tmoATnUSTrMPs42gyHI93sTg0caQ3sIaaXXVA4Pizl
	 aPToeAus/45JR4T9sx8h8ITLggPo6vvTMFyFMOXfIosIbip5X2aPF9ZN/SiNTawrpE
	 4NjRJ4FZWkUCYdBAAjv09IXiUAPVZekxJOKFAAhJ7uvpuusdDBLRMgXTydOfesLtp4
	 41em5F09jNuZw==
Date: Tue, 22 Dec 2026 21:53:49 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: [PATCH net v2 2/2] selftests: net: test ping flowlabel ownership
Message-ID: <1797976411.203628.3302249869825763100-2@proton.me>
In-Reply-To: <1797976411.203628.10527506025691342066-1@proton.me>
References: <1797976411.203628.10527506025691342066-1@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 1f9f750a66f966931e873488682af794c76034b0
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

The existing ping flowlabel tests check sends from the socket that owns
the label, but not from a second socket.

Extend the tests to verify that a second ping socket is rejected with
EINVAL for the exclusive label using either an IPV6_FLOWINFO cmsg or
sin6_flowinfo in the sendmsg sockaddr. Verify that sends without an
explicit flowlabel still succeed.

Tested in QEMU on 7.4-rc7 and net/main. Both cases fail on the unpatched
kernels and pass with the fix applied. The existing non-ping flowlabel
tests pass as well.

Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v2:
- Rebase onto net/main (a229aea7c95a).

v1: https://lore.kernel.org/netdev/179752922044.186053.14700198201617141523=
@proton.me/

 tools/testing/selftests/net/ipv6_flowlabel.c | 52 +++++++++++++++++---
 1 file changed, 45 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/net/ipv6_flowlabel.c b/tools/testing/s=
elftests/net/ipv6_flowlabel.c
index 708a98222..b2fc2908c 100644
--- a/tools/testing/selftests/net/ipv6_flowlabel.c
+++ b/tools/testing/selftests/net/ipv6_flowlabel.c
@@ -50,9 +50,11 @@ static struct sockaddr_in6 addr =3D {
 =09.sin6_addr =3D IN6ADDR_LOOPBACK_INIT,
 };
=20
-static void do_send(int fd, bool with_flowlabel, uint32_t flowlabel)
+static void do_send(int fd, bool with_flowlabel, uint32_t flowlabel,
+=09=09    int expected_errno)
 {
 =09char control[CMSG_SPACE(sizeof(flowlabel))] =3D {0};
+=09struct sockaddr_in6 dst =3D addr;
 =09struct msghdr msg =3D {0};
 =09struct iovec iov =3D {
 =09=09.iov_base =3D (char *)cfg_data,
@@ -69,8 +71,9 @@ static void do_send(int fd, bool with_flowlabel, uint32_t=
 flowlabel)
 =09msg.msg_iovlen =3D 1;
=20
 =09if (use_flowinfo_send) {
-=09=09msg.msg_name =3D &addr;
-=09=09msg.msg_namelen =3D sizeof(addr);
+=09=09dst.sin6_flowinfo =3D htonl(flowlabel);
+=09=09msg.msg_name =3D &dst;
+=09=09msg.msg_namelen =3D sizeof(dst);
 =09} else if (with_flowlabel) {
 =09=09struct cmsghdr *cm;
=20
@@ -84,9 +87,20 @@ static void do_send(int fd, bool with_flowlabel, uint32_=
t flowlabel)
 =09=09msg.msg_controllen =3D sizeof(control);
 =09}
=20
+=09errno =3D 0;
 =09ret =3D sendmsg(fd, &msg, 0);
+=09if (expected_errno) {
+=09=09if (ret !=3D -1 || errno !=3D expected_errno)
+=09=09=09error(1, 0, "send label %u: ret=3D%d errno=3D%d, expected errno=
=3D%d",
+=09=09=09      flowlabel, ret, errno, expected_errno);
+=09=09fprintf(stderr, "send with label %u rejected as expected\n",
+=09=09=09flowlabel);
+=09=09return;
+=09}
 =09if (ret =3D=3D -1)
 =09=09error(1, errno, "send");
+=09if (ret !=3D (int)iov.iov_len)
+=09=09error(1, 0, "send: length mismatch");
=20
 =09if (with_flowlabel)
 =09=09fprintf(stderr, "sent with label %u\n", flowlabel);
@@ -151,6 +165,28 @@ static void do_recv(int fd, bool with_flowlabel, uint3=
2_t expect)
 =09}
 }
=20
+static void test_ping_flowlabel_ownership(void)
+{
+=09const int one =3D 1;
+=09int fd;
+
+=09fd =3D socket(PF_INET6, SOCK_DGRAM, IPPROTO_ICMPV6);
+=09if (fd =3D=3D -1)
+=09=09error(1, errno, "socket ping");
+
+=09if (connect(fd, (void *)&addr, sizeof(addr)))
+=09=09error(1, errno, "connect ping");
+=09if (use_flowinfo_send &&
+=09    setsockopt(fd, SOL_IPV6, IPV6_FLOWINFO_SEND, &one, sizeof(one)))
+=09=09error(1, errno, "setsockopt flowinfo_send");
+
+=09do_send(fd, true, cfg_label, EINVAL);
+=09do_send(fd, false, 0, 0);
+
+=09if (close(fd))
+=09=09error(1, errno, "close ping");
+}
+
 static bool get_autoflowlabel_enabled(void)
 {
 =09int fd, ret;
@@ -245,26 +281,28 @@ int main(int argc, char **argv)
=20
 =09if (get_autoflowlabel_enabled()) {
 =09=09fprintf(stderr, "send no label: recv auto flowlabel\n");
-=09=09do_send(fdt, false, 0);
+=09=09do_send(fdt, false, 0, 0);
 =09=09do_recv(fdr, true, FLOWLABEL_WILDCARD);
 =09} else {
 =09=09fprintf(stderr, "send no label: recv no label (auto off)\n");
-=09=09do_send(fdt, false, 0);
+=09=09do_send(fdt, false, 0, 0);
 =09=09do_recv(fdr, false, 0);
 =09}
=20
 =09if (use_flowinfo_send) {
 =09=09fprintf(stderr, "using IPV6_FLOWINFO_SEND to send label\n");
-=09=09addr.sin6_flowinfo =3D htonl(cfg_label);
 =09=09if (setsockopt(fdt, SOL_IPV6, IPV6_FLOWINFO_SEND, &one,
 =09=09=09       sizeof(one)) =3D=3D -1)
 =09=09=09error(1, errno, "setsockopt flowinfo_send");
 =09}
=20
 =09fprintf(stderr, "send label\n");
-=09do_send(fdt, true, cfg_label);
+=09do_send(fdt, true, cfg_label, 0);
 =09do_recv(fdr, true, cfg_label);
=20
+=09if (use_ping)
+=09=09test_ping_flowlabel_ownership();
+
 =09if (close(fdr))
 =09=09error(1, errno, "close r");
 =09if (!use_ping && close(fdt))
--=20
2.56.1



