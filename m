Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598319;
	b=c80pgnzJK2DAxw5963KjJXFuiYpPpqkPbyua0uUVQJF+1bxiyR5OgFVmdHlFz0yqnX1P
	 8wQKQi35xSDiY7aHmadbZETWb+WlowIEwoiZFKZvArkDT7CdjTVls4lR+FPY9V6Rh582a
	 y2T+wrKd5ZTr3tn3hm0aQBo4GOq+GHsjoHAsM965Jq6u2BYL9WDgSm/Uy9XQcHuT+QJ3/
	 StpomfU/zt0Ly0sd1DyVc/oEwDRZryO9rqU9Z1iRajlrsXvJRas1CVA5S/K/3LJDOmRdO
	 QewYISs6EpNuj+enI+FdgsLdmNoiZmbtQinCQWLXPBxXIPa++GMHy0KgWPD7dvJLTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
	b=SsceA5dGMHkRP4yaBNBnAo2f7CX+EgOThRiPQoKmZ0nUKNGWKFV3cug6VngIX+4hipJr
	 8pGbD1R9nx8kDwvHnwi+rUwOOe8HYpkUmydWsx0MT1RKSjCldXxnNmqagkvaeLLSRygWx
	 CB5L92UactU2gToxMw0o+tUmOn/zxzxV/qeMfrp3SlSD9cxNLksOgjM6sqwLvuEFoqF7Z
	 rGteDyHD+R+29/EU/VP5a5xzLT3xL08V2bhPSjU8z2ujVRibM+UsgmC1kqE0jvbmDaAXP
	 QOb2VNYtAvznRaQZ8ZN2wi7JklAavp+bNVpcVCW0pKOhr5bidLeJfj44eG6zfBuWKaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sOj9TsGJ;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E3960A6F63
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 23:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E3960A6F63
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sOj9TsGJ
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55429585ecso149192966b.3
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 15:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598317; x=1797203117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
        b=sOj9TsGJq2MccuCxs9Y1JIvRmb4hifuHgJ/x7h/6mbleMbEerF2hDa8jxCZrCvyi6D
         VsufIl5bjeZRwgZlB0v5muHr+h4qBbAaVq6FOO5uTTj6G9X3jCZeRmod5ymgJmcJ7ins
         YpTaU5DYP1CznmIpTy29Zx+FaeygrdZT+2HMO0/p8ehQotiXLSLDxbkZCKCgctQCbkFN
         gQfmYOnevaSpdy98GqjyNi82dOlTEXdsWe/Znq5oQiIFCmK6UKsrzy7F4/LnYVTOL5lc
         JEOAedBXhYn7Z2AVGAJZbo+KtYo7hmOnP1g8ny5Mnult4WpEhqSqcv+rV2jUbmKNFR0x
         yvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598317; x=1797203117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
        b=gsY5+bJMJOI9xJvrWFz4F4RHonDOE8ZhO+cbOTgOFeGLVLPkqth/0v5zvMGAkpBJuT
         TyRcARy6nDcOD+6FV7z2hSztTiqhTEB3pMsZ7ssB+Pnt/Xy1ztXQOcOwzyKAUkijHxbW
         p7SWRcJ9Cl5LDzHS1piy+xzX4GBVfxrZbjF6EarphPShulGlajP4O8D9orrUuE4T1whZ
         ZXZFGlyk+kSuTPblSVDspPg3SfFwnDoeO+1twZDH1rbXk0okRM3d3kPZl76NhxlYbHrZ
         81WytpncX7nuH7c1XWH6h7h8cbpKud4Ffm+l4/eZPlYnR6uNgubJd9wdlqmry+Cz3AJY
         vVGQ==
X-Forwarded-Encrypted: i=1; AL+hErFd9NfLFsqTgS0sA7by6FCTIkcLsYzX008Cw/ov9kJrC/Q7ZnTXw04COqZ5CNMhv2fRhS2eC2iFimwJ/bc5r34=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ti6LPRPn6W5L6Deanp/PSFEY455RrQjs0ar2q9aq+Ud0sP+SK
	c+tZbdMP4RsY6W609M2W+K0lR7NvPmeWoHPidUQLwHWqTfe0B8GTczrY/2bOdFWP3g==
X-Gm-Gg: AZFdTZdbpKYqd5dtL04hWKtYvyuUC4ouuzFT4JoN3p9te/I3AcUXjXfb4oFeVB0OUzJ
	u93/8+QaIt820gTnJD1XaFc4OFcVPFVbznuiTMyBtAhpfAvOEGJI14wicGl+JdXnDy+YHEKRR8i
	VEwt7wCkny1AQgIhzKkJJEjsQG9RqZTVNq71i/XjAa5dDWuyjHfyO890PVr0dd/57imahavSMbs
	v/LzYaxW3HdY6Z4yT0kzsPUhGdNufc1QouG3yTJE1cCyJSNy8B5TZA6RXVzaKatcNvbDVRIIfMP
	FLR9nx79dWxIXdpfV26ygiBpMUpzIt7KQYTa6V/U7XfF72UEloycbooFat4RyqCnyPlfMWu7hq7
	4vd3PstbCXzYlDR2Bb1BtMyo13J5yxAMXi4e1GyRWMRogX/+wPwVNN2uuh/nSMWQjvC45ZyQ8qM
	X0wCKA8lYU/EU5k9btS+ffH1BbilhBVYiDE+97zhG0tvKIN98Y6zurggDVz5MlBX6k0dpFGywwQ
	k2mBpbX1MbvF6Y/199XoiDYRWMeI01jcpp16iVoGRBdimW3W1nunEBJOvaR4AlqoRCX4ij5/RSp
	l61YAY81KKrYj+u7vJBpNTowE+yVNA87Hv8nx9NNGreCKUZnzze/XuI+tp/gbpMBGac4FONpb71
	T5LeLTYnTdDyTVlVDV60n3Icc/xI1hU61peGFcz97dDawdH9A6xF1pPs5N2o4adWBLOsDcwlNob
	SlrXvs+VFgYM/WDpNFkVO/bJLQSmebLmq8DSfJTv8Bdp3IqVjeIViRVtDzzHXX9YyXEgOrOSwYH
	ORVVUrXKjHA2rI+eC0q4Opz0XfAEeAKhqbQPTT/oGsiiYnRjoxHFXZe/P3fK3H69kU07G3nvfP8
	XzT+jJNCUeDiFPP3exY6vjk723y5YNdLVudrCbR+VZM=
X-Received: by 2002:a17:907:c48c:b0:c42:2f4e:522a with SMTP id a640c23a62f3a-c52624d3568mr549624866b.25.1796598317525;
        Sun, 06 Dec 2026 15:05:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 0/4] netfilter: flowtable: untagged pvid of a bridge port
Date: Mon,  7 Dec 2026 00:05:12 +0100
Message-ID: <20261206230517.631458-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

On a VLAN-filtering bridge over switch ports, with the LAN on an untagged
bridge VLAN, the software flowtable never matches packets from the LAN
and, since the transmit path pushes the VLAN itself, sends the replies to
the LAN tagged. OpenWrt reported it on a realtek switch (Link in 1/4).

Patch 1 leaves the untagged PVID of a bridge port out of the flow, for
switchdev ports as it already is for the others, ignores that tag in the
lookup when the switch adds it, and offloads only a VLAN that is the
untagged PVID of the port. Patch 2 adds the software-bridge cases to
nft_flowtable.sh.

Patch 3 (new) checks a port that keeps the bridge VLAN: with the address
on the bridge itself, a port that sends the bridge PVID untagged takes
an untagged frame into its own PVID, which reaches the bridge untagged
only if the bridge has that VLAN untagged too. Otherwise the frame would
be routed with the flow of a VLAN it is not in. Patch 4 adds these
cases to nft_flowtable.sh.

The switchdev path was reproduced in QEMU with dsa_loop and a switch
model on a veth, in three modes, as for v1. nft_flowtable.sh: with v1
only, the four "other port pvid" checks of patch 4 fail (IPv4 and IPv6,
two transfer sizes); with this series all 74 checks pass, three runs.
All runs with KASAN and lockdep. No struct changes size.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- Patches 3 and 4 (new): the PVID check for DEV_PATH_BR_VLAN_KEEP.
- Patches 1 and 2 unchanged.
- v1: https://lore.kernel.org/netfilter-devel/20261205211954.22155-1-julius@bairaktaris.de/


Julius Bairaktaris (4):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port
  netfilter: flowtable: check the pvid of a port that keeps the bridge
    vlan
  selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on
    a port

 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_ip.c              |  41 ++-
 net/netfilter/nf_flow_table_path.c            |  61 ++++-
 .../selftests/net/netfilter/nft_flowtable.sh  | 245 ++++++++++++++++++
 4 files changed, 338 insertions(+), 10 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

