Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505598;
	b=VpPvJP2oPPpx1hdV559ewSjIvXnD6JaTWGDfiH7EZv2TOsCylHU9bbX39MZZHUlXcVQH
	 0RnHIx87QNNJ+R8PjeDrRBpNJH7h7+AOyobuGRtRRGDXjPmGlK3Kaj/B1VDtlYSQyg9aC
	 RDBoQvrV6R6FwUKN8+aJfkavtfdQeRArPX5xM7tOGzWQCwEtcIDXjcofjYVt4ojODtqKm
	 Y53XbmgP2CQJpDzG+a0d+Fy050rCyylijhxHUHo8tvyxQBKolhvZ8/kOpf65X1nC8ZkNF
	 KGdu6D/9VY/VqCb8mmT0XBUjJkw9SfrKonKu8WPkz2iDQHnXst6Ewt2yQxw42DWBvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
	b=iExQBwBTAetnCzQFycON9mL2WR3/+gm8E2N2AalhSPLnmvOBj58w6kzmr9SkJbDSHtQq
	 +FOCCj2/5ccbO2yhTScfy9yI+JNcNTM7Pwo4kBnXaezEXbI/u6fMknP7boSy4GhIJzmSh
	 pNA+DY3kLUgJ0RxgOyGjbR5MYeq5uJqDKCQHGkwvN4zDUeWWDg+IvbnLGwgIQu4UIoXbD
	 uW+Bc2Jm1aSLpyUwv7Mb952sJIhg7iSRBZo1B7ODzUb5kwoG3a8BoAHTcC2V4e/YEv5Fn
	 +nn6PaPABowDXBFHYM6ihvS9F9YT1HUUWcGhsHIlznG15Wh3e/YSpCRe3Y6Hk63gCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZXIu+qH;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EF5606A32F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 21:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EF5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZXIu+qH
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c526cd606f0so202734866b.3
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 13:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505596; x=1797110396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
        b=OZXIu+qHpMDnEkyiGlI8yBWrt5Q17gXdXEx3L5iBDOLFgjM8z8fBqq2ztkZJaB2YI2
         oMsVpq/TJo00UveKZT6qwNe0xbZA7vB9cYqpbi9L2t/z+qkwH9s8mVJCW3TuGHq7Wubo
         fO3fLuxYQilzx2J27mjVo9tppMBXSrCc8bBoZoSRmtSpRsKMEosH5kZirCtubj4z57YL
         KurvY5qGjgKgrzOX6IKZXH6/BMZJDCU7r1IhDWziDK1Qx/WcmTxHQcoPVkHNQ+u7sqcc
         5YxUyrx+7vI54VML0QnzDQOIjZnjAF78uxktRWz/J3H2DiTBhxboZ0/M1bHXWfgaFv7o
         ycMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505596; x=1797110396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
        b=SkD6vdDhEL539Fi3z++nz287F+/x4PjB4PDf1i0FuSC4CtecZHSiTcrptgN6p7JCiI
         5x8yDKzKo56mhrUVg8FO4YeF5IBe0omuRLg/pHacGDzJEMV4tJRrQ38XOGZmwcyuwK9y
         LssY1FuutOuzkhNUO8SEi5rD+4LLfAK1UjfF8xJeGSYkoXPDDuq+wisWlHcMn9WbS22X
         7+7zfZOJKWRFzPBjOYJkDNOXoZUbTps3LjPp8uJVZWmkPLhj6+CDomH1AT5c4MoZZ9Ur
         DZR5WsAMAYSmuRqUSIOPn7gsmlwTaPlDtI2jpP6VhrV2oJjy07ioBsKSuPLblPDS/MdL
         ZEJA==
X-Forwarded-Encrypted: i=1; AL+hErHYg/m/v27YMqnizJuI2b8dwoK7Mz5N+R8MeRbBad+I5FRIBxvdct02O5cJx8mY2dYmC1FEPupUdnR63nNzGtI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zmHo2wqFVf3jShH/ZMsUjbNqpB41cNE33P9O8r7W22r0gNOO/
	4bDMGQ2FXzlVnvh6QUdFX2inXFnh6degbJxcf76KVfK141Uszfqv89kGhNmRS53Hiw==
X-Gm-Gg: AZFdTZcZ/DVSoHQNYhCTPzgcvkkVRexLd3z6YTrxICYurlPDs26Ds7ebgUidWEIJzWR
	i1ny4UHR6CiUU/zVDh4zeW3K3nYXhe5v5GEeN2+nWo2UzINm1Is45OfGI5j9GLMUzKY4nG3o34T
	d/giQ7te9zI2gtAjFCKWpZL3dqCETNsLVGghxfMKQE6/Jd1QBOabSy+qGcRp8b9PA8UctkHTHFT
	O5WLgBjIOlcURZQgGOEzIHyo6b7F9aPVddVF7l7a6CcdhPtekfbKAhmxPV2051NQAkKcqMvwcFE
	ecrl99UZysR3gc4nyijY+afXiMm9w5ATzh/mFZNgXXhIul/DWZf7NlgeDMKfPHHsgvO5THGrJR8
	fW2Nfq6ZfALJH5wFr3ChZ2zNWDyvkIObVZQUEv7KLTx6s1y994aOjDjVXW8bRzKkw95v66G/H+Y
	h16Nb2zA/QXy0zzpJyq5Cg3WBYIswuseF/RJv+554c5s6opZZVvID1zdvhJzG+h0VQ95jZ51pH+
	+tcpfgfYsPy4S0iQmk8d9MPSpd2qfQcZxqrrc/BYZpLv+DNi0av/p93bwckjfZ37zf2PGF+Ovcp
	NKbENOJGM1EaMsVOGSqMjOyWKCw/3ri3ugJYSjIsc4VBAcMMe0zkRBd69i8I0wGENezXjkDCozt
	IOEXKWEGC3j6GAzxVs2oY6MCZW9DdL/CY/MQdfsEVcUXqXFHBINtjuFwAy8YXbo90X3mJdC5UNe
	jAeVZlGe9CKPOHtpqq0Rdv8oRnD4c9+DPuENgcaGLNYPdjMmTnGwbUPp5jxYSEF/CfHyb4/8bNR
	MI5uIl+SZWwUi+p9DCll2tS8E26SKH0gy2TDEs9/RRy5HDW1gnL1cvNlFl2vt53/117aqPTJTwG
	sGdfGd6B/Fd3d85G8S/y+kUkYzD6dThoPQ==
X-Received: by 2002:a17:907:ea5:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c526252d478mr404884466b.44.1796505595770;
        Sat, 05 Dec 2026 13:19:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm282593966b.75.2026.12.05.13.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:55 -0800 (PST)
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
Subject: [PATCH nf 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Sat,  5 Dec 2026 22:19:52 +0100
Message-ID: <20261205211954.22155-1-julius@bairaktaris.de>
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
the LAN tagged. OpenWrt reported it on a realtek switch (Link in 1/2).

Patch 1 leaves the untagged PVID of a bridge port out of the flow, for
switchdev ports as it already is for the others, ignores that tag in the
lookup when the switch adds it, and offloads only a VLAN that is the
untagged PVID of the port. Patch 2 adds the software-bridge cases to
nft_flowtable.sh.

The switchdev path was reproduced in QEMU with dsa_loop and a switch
model on a veth, in three modes: frames to the CPU untagged, the PVID tag
removed by the DSA core, and the PVID tag kept. Without patch 1, every
packet from the LAN takes the forward chain and the offloaded replies
leave the port tagged; with it, both directions stay in the flowtable and
the replies leave untagged, IPv4 and IPv6, UDP and TCP. nft_flowtable.sh
fails its four new checks without patch 1 and passes three runs with it.
All runs with KASAN and lockdep. No struct changes size.

in_vlan_ingress is no longer set after patch 1; I will remove it in
nf-next.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port

 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_ip.c              |  41 +++++-
 net/netfilter/nf_flow_table_path.c            |  29 +++-
 .../selftests/net/netfilter/nft_flowtable.sh  | 132 ++++++++++++++++++
 4 files changed, 193 insertions(+), 10 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

