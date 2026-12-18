Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589373;
	b=OdbJsdcY6wD8gjEUH/bb/tt0nSTN3D8QIlmqUWk+E31enf9V5JgzNDe6WJk3cK5VeytX
	 mbzWqk/LIq+FzpnKHq373JU4i1otUOf+xPCFv0Uw3c0L3DvhMa0I3UFg6W/kq07IMaRtu
	 +C9pAC583aOY3XZ+ceEU0SVIkkzyFtiG3h/fTMggoQd4gjcV6vtWbqUIdRFRa3xlybQdz
	 M3KyidTbzZtmrDyHhSqds6T/sdawUjTXGH1TrFH/pNOBb7KSuTucAZWBbLxOgNOUGAmcU
	 Oi2fn5ESfBjged+DJh92YqrXFjM9UbwyRuXtpHxltBwNWh/LdJULCwZ+0lh7vnIPQEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
	b=S6UhibawtQfncxaIPIhOKy0cb0TVtwSFOq3u8Pon7NCoo8lRwYeImhzpd5Yb2dhqlGee
	 2VxL7KFkobj7u/RsniWUJ/9IW91Tx84As3WMVowvD5bYBYaNDfuJxNHxILnSwdJE4NeQp
	 xpe2SbWa8GJgkAIztptIYX01014MyTlt8K2AU/ZaTQjm98FAvYJDhdnNlalZ/fjtvEfVZ
	 UGj6x9THQhcbvMYMUu+lyE2Z0EGE5sxkKuqJAoxsoPmmUPUiTyJRYUT9AFu6XUNxWa6mG
	 pojiIjtEpl+d/HYo9KLA45kWNB998ROr7472t8JOWTQcuSN38IROFYz1JIQzCoWAvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oK7ghoVr;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CFA606A6BA
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69CFA606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oK7ghoVr
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2035949a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 02:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589372; x=1798194172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=oK7ghoVrP/OxmTGde8Uc8pY56RbG5I45lQsSdXrEzjGy0e1gznZnhbQgUf1kt32Rwb
         y9whTt8jzStWm/jfygzQusdohR8IU6P3YHH2C56jLEln95ejXFew0i9Ypc66PN4i6AAV
         ZuxjQyYQHnZsKfpD9iDJ8ILRoGIFvEONTppQmsM9kQbP9DHlEZMrFTyFT9xyhpjgm4zL
         jkNWguLO3GS7ypsTj12EOcrUypNAjkd1vz11l+W7zyL8CXNnk5U6JqW7dHeEPvpgQRoS
         pnZq7CCy0bbAk3OoE5S+/zp9gsFYk7PJqqIn5XaYJ/Hqx2AR9LD3PgLKvk8RFKazVyXX
         pRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589372; x=1798194172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=Gs1CGPfz5SCd6p6iDTUb4WwDq4dlP7L1dFywnp8GaxrpZ5n3XzEyzLAZLDenxya5od
         dEqSsYHEGT69I+IsCcn9J65QgPWZ1Hv0jAwMzBpAX9aLLidn9cMJKNDtmT/He4PGOfbk
         Ay3O6hRAjZgxgBCuREfExAM+e5+wlfSWXxfqtZxE9uFWNjKtZDQjdlg3mQh8DAYuDXGQ
         wmIIsRLTiQf6ApLpagn9BsjOeXhvr1rI3/rlY9IjxEZN1sXYTfenqfMcKIgmUJ9qPpeB
         b65Ky+jVREUivc1Xl401WYLhh22ipIZLOchmBO6MHGo+pwikuke42nwn7JlzjmnVSVLk
         HB/w==
X-Forwarded-Encrypted: i=1; AL+hErHUR9JP9dDIaLskJ1w/gikANskM9kc8rwGm6Yw456EErZ5OaLp0r7iDkrwV1f57k7lYIdS7HvTYzVfuX/8dA4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXSlWHvK91mxzqgCs3DRmuq9UWN8Z+7+BUJZa8W1VBtUAE5NBv
	XOQjV8w5twoPWXYqF5B6w3SQh75dpjYLZ7nrVH8RWR9lavQ65bJ+whvkn9Jnav/sgw==
X-Gm-Gg: AZFdTZfy5DHFyVE1gk10pGgUXX893HyR6x1Rbw47mmoYb85IxL7EVfoxq11ucnVJ26a
	+7l2kG+rjhzpKCV9DDi2wfCdh0CWnja31lG6L5KjmaOAvMjIqyNo4os5kh7I9bpd7VqIb55K08v
	pc1nprxm2+Y0rzNU8R6YKL8ARp73hv5NUWqxn4ylFCJSGwsqdx2sGCRvVwyGOS/JiIvlaDX4vT+
	fzWKr6jox/VPsWBfUegM36p+jf6fDCobPultjYrSoL062sPopQVeHLdPRRa8pCKW18XiM5Wdp6A
	bK8d5J3a4vv+sROEox5uxQTHpJCjHFbmWccIOBUgJjT9aqyIoF1pJyku5UG4cLdR3WwTeMElEUt
	D0RMeEk0py88ecK4SxnClhGA0yAI9V3W9SvLqFKO0VIOklMgUnXGnjTxgc+ez1xltcGKNdawMg0
	9KABB5js1x4tJ0jmn3KWhX6b30IiK+BeupB9twV6rtP8BOT3MWuoXEirk8M5Li+EaORnL+1Kc+1
	vtgX3puMDg7p3Cs3h57xHAPki9vCdHSEqUZFlnWjDZ9OA8VFuuYk554wLc7c2HkyKnV7r4eAJaL
	volkThhPemS5Cm9clglpoVAgHAxtTFSbGwKdu5hIi2dJyCDNOBx5YAFNmdPvlluGQcOlJENJThq
	PCV+ttAR8oxdyMqeKPkJnVGfW5QYNha6baQ1FDKiPHm3PvKIP2m1zsVe1to4zBO6/U3kIx/ncdv
	GlCem+XqFzDhMm+UyyNKDuPqPv+OKIgwVa1CtuaHBVlvEj4iyGixussoVeoCiJtceDGgkDxYiuv
	Ce9cpnVfaJdcF4oVBtBF/loa2RL+4zk9Kiim8aCpLx9Epw25oCVTkeDihZaUhdYf85fh6GxqaX0
	RrKQdK2OBpcln88Gwc4i8RXPRGXyd+pqc8E=
X-Received: by 2002:a05:6402:4442:b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6cb36342934mr2718855a12.28.1797589371673;
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 0/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:50 +0100
Message-ID: <cover.1797588978.git.julius@bairaktaris.de>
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

A BEET SA drops every forwarded TCP GSO packet that takes the ESP GSO
path, with an offload device and also in software once esp4_offload or
esp6_offload is registered: the BEET encap functions leave
inner_transport_header unset and qdisc_pkt_len_segs_init() drops the
packet as SKB_DROP_REASON_SKB_BAD_GSO. Patch 1 saves the inner
transport header in BEET mode as transport mode does. Patch 2 adds
IPv4 and IPv6 cases for it to xfrm_state.sh, without an offload device.

Found while chasing GSO drops on forwarded tunnel traffic. In QEMU on
ipsec-next 4d12fa4df5c1, with tools/testing/selftests/net/config, the
two new cases fail without patch 1 in 3 of 3 runs (237 to 599 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass with it. On a kernel without the ESP offload
types the v2 cases passed without patch 1 (3 of 3 runs); they now skip.

The inner transport header comes from skb_transport_offset(), as in
transport and tunnel mode. For forwarded IPv6 with a Destination Options
or Routing header that offset is the extension header, which plain IPv6
forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Patch 2: load the ESP offload module of each case before its SAs are
  added and skip with a reason when it is not available, since an SA
  takes the offload type only when it is added; print a reason when
  socat is missing; stop the listener when the sender failed; remove
  the temporary file in cleanup() (Sashiko)
v2: https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  xfrm: set the inner transport header in BEET mode
  selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA

 net/xfrm/xfrm_output.c                    |  8 +++
 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 85 ++++++++++++++++++++++-
 3 files changed, 94 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

