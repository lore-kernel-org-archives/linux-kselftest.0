Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529258;
	b=25g8MDJbOxmuCaMH0bxqwzFMgVrD9i/8xCr29+TzG+cI2iOAozQxus1qzxlSQnDOkHDD
	 AMMkrrn4cdCxVNNaD9Q7RKBcA/WEe6ro5IJ1NkMmLIvDUL3TrlFG+9qk7x9RxRnly0/zh
	 vHJOnlP7GqIX93KewNQVZkxlkbmv7ndFUF9uI4QGs+XC7JW25dGjR6TxDaaZBzJ04enUH
	 qd9zTaBr7X/mWUB/qSaCVDH+mAXNmqsVtmYA53LVMfwT57qyk5bvqAIesLXgYgr+v/np9
	 NaZpH7bQ1ijK8jxCaZbJZ+0Ww4xMw15GnOurNwoB9KU88hlkeVfDldt4BmKI3avkd0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529258;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FTX3TsobdXlcfXHeZIeqjnA5+yoTFqtxLRZehYufr3M=;
	b=U6BFKmaNa/HBs4aXzceWeU5kMLnvVx5dPYungWOl/JoYBVYOSVw5VNsBwx4zYdw03FOb
	 9E1Xtv0Z8pmG0huSZiS+6FykeswI9xE3VivL336wnSGqtRhYRei4mqy4x3ariE3N0kpk1
	 HFWQC7wsu/cvWewaS5DBJIps7HvNGexM/LNxJx7OqhD1cuE+jJH9/RFkCVH+EI/QBvCvi
	 vaDqrlL9+rvcAXebQvnbSh7ESS6kEx2sqZTYMAgN9v2zk2ef/UKd8CAInQ1OvUBvstKAv
	 o6rq0kbNo5G2+22WvmaQMdY76mMX3vW/kj1v1i13iOsLH7YhElsPjU52pOHknLihf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=H2BBNjbL;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782A2606A696
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782A2606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=H2BBNjbL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797529243; x=1797788443;
	bh=FTX3TsobdXlcfXHeZIeqjnA5+yoTFqtxLRZehYufr3M=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=H2BBNjbLH9kQnJDXmqWlMlNntcKMAxmBlkkqCMlyzC6Z4b3M8bSodK8SFEFT5e/gZ
	 OTD2aFI/3Q8EoJg69qn/kpQWny/wQmBhkPRepERQ2aIzJpiQHk9q3K1MFK+fDOresy
	 bvIHmc7f3GHAFPbGUyghWQgWhSMbniA5PJVRnXcYyzOnfgdsH6QZN1tAg28Z/T25m9
	 1ukEgvRa9fJ1xvh1ArY08AoiKKrRerniQk024ZW7qIDZpnQXxQapWdoVZLjt+X3JL+
	 gcbTi5Ck1f9crIrwee7CYsL6DjDSevTr+FFiGwcZg/PG4YdinqhZSDbrSjh4lOnqVx
	 8Dkp4puWjgv/Q==
Date: Thu, 17 Dec 2026 17:40:38 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/2] selftests: net: test ping flowlabel ownership
Message-ID: <179752922045.186053.14105258601641997567@proton.me>
In-Reply-To: <179752922044.186053.14700198201617141523@proton.me>
References: <179752922044.186053.14700198201617141523@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 116e2002b4de66e92827a8ae228ad9487589566d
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

The existing ping flowlabel tests check sends from the socket
that owns the label but not from a second socket.

Extend the tests to check that a second socket cannot send
with the exclusive label using either IPV6_FLOWINFO or
sin6_flowinfo.  Check that sends without an explicit
flowlabel still succeed.

Tested with ipv6_flowlabel -l 1 -p and -l 2 -p -s on 7.4-rc7
and net/main.  Both tests fail on the unpatched kernels and
pass with the fix applied.

Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 tools/testing/selftests/net/ipv6_flowlabel.c | 52 +++++++++++++++++---
 1 file changed, 45 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/net/ipv6_flowlabel.c b/tools/testing/s=
elftests/net/ipv6_flowlabel.c
index 708a982..b2fc290 100644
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
@@ -151,6 +165,28 @@ parse_cmsg:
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


