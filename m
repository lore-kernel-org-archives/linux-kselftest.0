Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529251;
	b=aM0JT+YX/KdJ0IrDyPAzMaTkOppoh5Uf8lkCzs7dqvrNmJonzfeUObD5myYxlTr4CzBI
	 kN1yS7b0Rhj8tRkH1O5XjLpBlFXQnlSPwrl+Ect+3h+hi5ADHkPUOK8KqdkVgynz4uHDK
	 FM9lAkzXecYMnpgm18lK4VdV4Rkj+psS3X/0NDphsfPXm1h6GcdEnmQRZ+kENnS7OaT5+
	 LJy9HTfusyigkWdSbAvOL7nI2nPLvPZ+THkSQiBEbqrIilf+cxBKKq0Ryz8FOmE+iI354
	 sPDGCfgN/+OabmLOiYj6HsabeLgtg5elElzvsIePytqSDQDt9puw0LGZCke4yRlHsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529251;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=di6+lZQ3F5mvUimMS7R5B9v89FNBsWMx8QHCsIhdm9Y=;
	b=BRMsSBzLkVKtK75oZ99JqnGzNXXg1YhC7//bDemFLge0HpGZ+MJyznz7SOLz1JL5JmcJ
	 24wHFswD4RmqZ2EE7rpMrAWySpVgIU5+Z5YNqm6NaEiN33HMtAl2UulU3JLwZZJBTDawB
	 PGn3lP+kFvKhZa0vVnnM8+M3z+ksnbAFCLzyVkV+si0Op4HOUKzL60fhaYouV4r7bpSm5
	 06OJf1XNBrU2Y22uGeK/c6jUmDhVIGaTUY0aSxfE1YMZQIHkmk4So2hrvRzIFJVD4Hce9
	 U46FUvPZoC0AgZWLu+PeCSkNIho3O0Ro78Jp5u8nEJg4otMo0xeh4pvcI1NG3TlvL7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="F6XPmtF/";
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2D2606A338;
	Thu, 17 Dec 2026 17:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC2D2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=F6XPmtF/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797529235; x=1797788435;
	bh=di6+lZQ3F5mvUimMS7R5B9v89FNBsWMx8QHCsIhdm9Y=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=F6XPmtF/kPqtZzbimUWx8W6myjNpzjtRqr9twG/SSj6+ShLl8ldWNYoGN8eCLpr/n
	 LSf2A73/8tU/ky0SXCEHtGW2RFko5m4hyQ/BikEaWm1x1Q6ZnLSOZ6idd6Jf5q6hcC
	 vRn7yhWnqCzE6iyYRLcWuOiuoTI8ve476tNbQrfcNxAKhriZAFcA/39z1fdg8anlc+
	 Y0t8TMy3ruDZHQ6kDYjTXlSJT4ADJhNy1otlVB55cK7bCmBm7jQZx47WgLZkirCG+l
	 u1D3C9OcIG2cSqQRrRHN5JjPiFPBKGS3F81KfC9m+RBP5tZmU3JK5yj0gmTIjmobS9
	 xh3xQIQotDNTg==
Date: Thu, 17 Dec 2026 17:40:29 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: [PATCH net 1/2] ipv6: ping: validate flowlabel ownership
Message-ID: <179752922044.186053.14700198201617141523@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: d2629db0174e1797c38d632003a7588f46f64905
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

Unlike UDPv6, ping_v6_sendmsg() does not validate flowlabels
supplied through sin6_flowinfo or an IPV6_FLOWINFO cmsg.
A ping socket can therefore send packets with a flowlabel
allocated exclusively to another socket.

Check the final flowlabel with fl6_sock_lookup() after
ip6_datagram_send_ctl() and return -EINVAL on lookup errors.
Release the reference immediately since ping does not use
the flowlabel's transmit options.

I found this during an LLM-assisted code review and reproduced
it with a standalone userspace program on 7.4-rc7 and net/main.

On the unpatched kernels, both ping sends returned 8 and
AF_PACKET captured ICMPv6 echo requests carrying the unowned
label.  UDPv6 rejected the same label with EINVAL.

With the fix applied, both ping sends failed with EINVAL,
while sends without an explicit flowlabel still succeeded.
The regression tests in the following patch also pass with
the fix applied.

Fixes: e6652a8ef3e6 ("net: ping6: Fix ping -6 with interface name")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 net/ipv6/ping.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/ipv6/ping.c b/net/ipv6/ping.c
index 6e90d0b..07f6f2e 100644
--- a/net/ipv6/ping.c
+++ b/net/ipv6/ping.c
@@ -137,6 +137,15 @@ static int ping_v6_sendmsg(struct sock *sk, struct msg=
hdr *msg, size_t len)
 =09=09ipc6.opt =3D NULL;
 =09}
=20
+=09if (fl6.flowlabel & IPV6_FLOWLABEL_MASK) {
+=09=09struct ip6_flowlabel *flowlabel;
+
+=09=09flowlabel =3D fl6_sock_lookup(sk, fl6.flowlabel);
+=09=09if (IS_ERR(flowlabel))
+=09=09=09return -EINVAL;
+=09=09fl6_sock_release(flowlabel);
+=09}
+
 =09fl6.flowi6_proto =3D IPPROTO_ICMPV6;
 =09fl6.saddr =3D np->saddr;
 =09fl6.daddr =3D *daddr;
--=20
2.56.1


