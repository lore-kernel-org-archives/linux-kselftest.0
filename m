Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679852;
	b=gjxzWMt32RL6giukArHlWCKjKS7Lf5yL7Ra0GdhiWgqiniXHExyOHYmEwR0N9xtd+c9Z
	 KN1RsCe5VYe30E79VnciRnRmCEhbvPGPRlawD5h2r+XyoGKpW8voQjwMdy9Ztf7HoLD23
	 CtffJsCDcO5tRHVL5WIONghy/srdY0VU0e824E2dqn9ERSl5YDzfQ1z9gUQQJBnpYWtzy
	 OeNszgvfTna9Q9wXwlU9Cna1VC35OVeNZdsP2UgqnFvs7xbc3j/YaaYMW7wPYAmn5+cL/
	 qm61qmYdKAPYZjjljxoOpj7iN6ucgXYml+9aRpXSqL9fwPVOeqqHzaaS6xStUKSKXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AO8Jwu/nIVcZkiOfs0BAmPlZCnfGNg3EpCeHUUnhBx4=;
	b=F8a1QBkL5mLcghtXkL6lKr1s2TwlYTRmfwFStEFwoLvvTYMa8hiy+bLJxOPEf2+ab2xG
	 1/Wl81SFSmQvxMnhbHRzBPcbmDymThPCYj2qOYfFxt/gzc/Iniso0EnwhRATBXkv1VZgo
	 qUNOsyCAQhlwJDsOluf4TxcVcfH3IfHphHRyQ9CeuOqkBnRbUpdl1CYgSrTWHDw53grxG
	 2XJ9M291Of+vMMfFPnvUTeDqCw3DTDgCI7/YbTpUbNIXO9V2lvxPrZ4LUR/u2yRc+KYA1
	 mv35iAg5tVfP8aUasIM7aEZv1O9+h+VsGBGsDHPfpkzcDPf1u34cmtEAFAXZwCXQZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RwnVIiJ0;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0632E606A336
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 11:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0632E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RwnVIiJ0
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a192844so408651466b.1
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 03:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679850; x=1798284650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AO8Jwu/nIVcZkiOfs0BAmPlZCnfGNg3EpCeHUUnhBx4=;
        b=RwnVIiJ0jcqbUy5h+tfS0vGZySGPiu98zPGYNF4QjogzbS6S8Yxhy4RML+6hW2nRg1
         NH9BCKH7Eb3GJM/zySHtlTByoeS0D5pjZ+4BaB5yq8xL2kcEYbyE2qF6TevsOJYHeoVF
         uJ2hFytj1MWiJ8kLzFmGY86vsPQJ5akfwSW7Fxx3PTKbKyHYiyqkGnCT+4FLi2lASrH8
         g0y/IvN+I6+p5ErPTPcK8IdwKuEHD1NuaSyTPbW+UaltNe8XkQlYf1J6NdssadExdlL8
         GZN2e4nmvQu7tC3SH47aFNXmxBlJi9lk974GUhmv9wWYEz4ZeO9qAGar93/ztBqHqBYL
         s3zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679850; x=1798284650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AO8Jwu/nIVcZkiOfs0BAmPlZCnfGNg3EpCeHUUnhBx4=;
        b=sXYSEgYUGTsz4ZVQL7ZUC+AH4tL7jsK7mVn45M3hTnCPKOIGxuQf7SkX5EOwURQCz7
         NhcAMPm3OPooacHyeRn06qBu/JfL6Bnqsjn5WSTvYDREueQ+fGxI3RdgMi8yPpoKJLN1
         JhoeU/MLQXDaf741pGXW73jFVkSbWceB1R+5q26TZITRYHJqFA7NBqyq7PR2t1opd9NX
         nF9XdIe+6on8P3lTmC3ZlPAilIIWWzdRQVNoYlgdmGK76Kz497GlXL0c56PirEQDiMH7
         bTSTaTQZLInk4R/th8ZEOw6QtqEP/BsrqRO1M95Q+UwD0s2ra0PpM7RhB1Q5GtTqQ0Po
         3Wcw==
X-Forwarded-Encrypted: i=1; AL+hErExRKrGdShaHDNQ/sKH7P8z39N/Mdlg15t0qj0cII89ynx40xxJget6nGJFz5r6kRpPGhnTsAOxPoHw+25KSzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe1TfNaIpCfiSt8Z1NsEPrd/FCfw2zd6HrVQm376E2nEJwDBV7
	kijA6wfwz8ok6BBXDsGC2iXYet/RUBxqpQ6CVEOhV1bTWkbZ8QXtjAoa8Sl3fJ8h0A==
X-Gm-Gg: AZFdTZckL00N1CinXb3JDlR/wy3jFmBxm/isCyoXjyF3fAmpgqxBPNGr0i6PXMO8O3f
	sSOvTpYC0yafn65T6KQhDb08NzPpTlVE3v+Wjt5vT2gGVpO5cnaFVsuUsDuqjx/0n/JEWy5mCP7
	NVLLVshc1aNcX1epkPDeFk75CtlqkUenSUlrV353DxYt17j+iKlY2+/L/AUA7+OJEz1JpZ7Lff+
	5UMKk4BBgWMc150i0iOpfjjFXL/IbohEMC2guHxDeOn4EBvN0SopXl8uNh1LGk4uPzqcgDZtPyB
	s3WpYYn5mtDm4nAoAkiHTvtreqHHNZnoJ0g6OgzmPsWdfvgT+DhC/lZ1/Wg0Trv3hESN0/x+BTe
	wKRZ0C9t4EF2dX7cKFXpRDNH0nmJvCRXO01p5WEUsUSXHKE1C2z3b/93eOUdDOnhMnIr7axHntd
	VN6fEmYiM9CTAiShHbh7BTee7iferb3Zf0e8Sr5MtzHGCYlnJu6hjz1VGojEAVc1Tb+zadrU/Ad
	uzmhtqyFtTDZZPJjsrkT3uWA7HbZszXTt/dNeAF6Uy5UeRS1dNBv5o8qz7Z+GPH2vqYFRWX5Rqx
	7WIV54glzMbrMfKomfGJ1qaIg7aZbkwb2D9J2FTpWdk5md/V3wWWhEeUlEkzKhBa2ZnX5nOh0Hy
	XzVoP436bRKJ1a2rm7mE7NE3MWYp4hi5Dqxu+0LIqDNvFsZGglrzP9qI9r5BN3Ei5mzV9gJPG2C
	6iraqb7DjNVe3Kx8MvymlYwUb1mxf4TWWcSy3coh4DmYNjtSzvi58wuPk7v13xwDat4sZPf9tuj
	0dOUEaGcl84s2++noJoAquc9XJueBsMc/1JmeKrWQEZrVPmFepwlghjnyVyJbNikw/TjNzvie/k
	CpLR/Az/xQBHQnJk53uT05QAhatj0am1bg==
X-Received: by 2002:a17:907:94c5:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c599c20de4emr75372566b.2.1797679850388;
        Sat, 19 Dec 2026 03:30:50 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:49 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 4/4] selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on a port
Date: Sat, 19 Dec 2026 12:30:41 +0100
Message-ID: <20261219113041.2591059-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219113041.2591059-1-julius@bairaktaris.de>
References: <20261219113041.2591059-1-julius@bairaktaris.de>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a case with the address on the vlan filtering bridge br0 itself,
whose PVID is VLAN 10, and veth0 an untagged member of VLAN 10. ns1
sends its frames tagged with VID 10 and receives the replies untagged.

With VLAN 10 the PVID of veth0 as well, the flow is offloaded. With PVID
20 on veth0, an untagged frame from veth0 belongs to VLAN 20, so the
flow must not be offloaded and both forward counters see the whole file.
Once br0 has VLAN 20 untagged as well and ns1 sends untagged, such a
frame reaches br0 untagged and the flow is offloaded again. The forward
path looks ns1 up in VLAN 10, which its untagged frames do not teach the
bridge, so the case flushes the learnt entries and adds a static one.

All cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 5b3d0c92a5727..a99683f87a00b 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -972,12 +972,84 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Another test:
+# the address is on the vlan filtering bridge br0 itself, whose pvid is
+# VLAN 10, and veth0 sends VLAN 10 untagged.  ns1 sends frames tagged with
+# VID 10 and gets them back untagged.
+test_bridge_self_pvid() {
+local mac
+
+if ! bridge -V >/dev/null 2>&1 ||
+   ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2>/dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	[ "$ret" -eq 0 ] && ret=$ksft_skip
+	return
+fi
+ip -net "$ns1" link add name br0 type bridge \
+	vlan_filtering 1 vlan_default_pvid 0
+ip -net "$nsr1" addr flush dev veth0 scope global
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+bridge -n "$nsr1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$nsr1" addr add 10.0.1.1/24 dev br0
+ip -net "$nsr1" addr add dead:1::1/64 dev br0 nodad
+ip netns exec "$nsr1" sysctl net.ipv4.conf.br0.forwarding=1 > /dev/null
+
+ip -net "$ns1" addr flush dev eth0 scope global
+ip -net "$ns1" link set eth0 master br0
+ip -net "$ns1" link set up dev br0
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid
+bridge -n "$ns1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$ns1" addr add 10.0.1.99/24 dev br0
+ip -net "$ns1" addr add dead:1::99/64 dev br0 nodad
+ip -net "$ns1" route replace default via 10.0.1.1
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$ns2" route add default via dead:2::1
+
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+test_bridge_xfer "bridge self pvid, tagged from ns1"
+
+# veth0 sends VLAN 10 untagged, but its pvid is VLAN 20: an untagged
+# frame from veth0 is not in VLAN 10, so no flow.
+bridge -n "$nsr1" vlan add vid 10 dev veth0 untagged
+bridge -n "$nsr1" vlan add vid 20 dev veth0 pvid untagged
+test_bridge_xfer "bridge self pvid, other port pvid" slow
+
+# br0 has VLAN 20, the pvid of veth0, untagged as well: an untagged frame
+# from veth0 reaches br0 untagged, so the flow is offloaded.  ns1 sends
+# its frames untagged.  The forward path looks ns1 up in VLAN 10, the pvid
+# of br0, which its untagged frames do not teach the bridge: replace the
+# entry learnt above with a static one.
+bridge -n "$nsr1" vlan add vid 20 dev br0 untagged self
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid untagged
+ip -net "$nsr1" link set dev br0 type bridge fdb_flush
+mac=$(ip netns exec "$ns1" cat /sys/class/net/br0/address)
+bridge -n "$nsr1" fdb add "$mac" dev veth0 vlan 10 master static
+test_bridge_xfer "bridge self pvid, port pvid untagged on br0"
+
+# restore test topology
+ip -net "$nsr1" link delete br0 type bridge
+ip -net "$ns1" link delete br0 type bridge
+ip -net "$ns2" route del default via dead:2::1
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev eth0
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns1" addr add dead:1::99/64 dev eth0 nodad
+ip -net "$ns1" route add default via dead:1::1
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
+ip -net "$nsr1" link set up dev veth0
+}
+
 test_ipip
 
 test_bridge
 
 test_bridge_vlan_pvid
 
+test_bridge_self_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

