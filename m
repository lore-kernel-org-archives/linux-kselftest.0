Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093001;
	b=l2O5Jf8Wl5yvQnP68TZME2cFwpdYrbIP/9tmrlJ11DonGhsnINdP1Zr3UH5iQnAe9wfQ
	 ePiWhkh5ddLS2LPwNvTnbUtQMVBtob1zR46hw1xvKIsaxgPRDZSHGdvzgf0IHBq3Mrup2
	 4e72jqX/KSHvTkI6kX+f22blfb2MGVTT405v8Dg3yt9BBpuZK33KviAjCeh7mDJptWZ2M
	 Nz5pKfbukRXHZMThq9+S+rVmvYRkG8lYoFzX+e7sFw54AW7QWMjtWq8r9mbNIdQhrOQwS
	 NkAGGjhquwcfxK3QhsvVCgOJEIWPFmNLGuVHCgnDXaI03QmmvUIR90eIwZT45mY7g5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
	b=Qrb5rfRcEiooY87mbIXvNty09II1VcB03uDbkVlFjagQ2tfSzEOVduQKDcHdsIXsgtSm
	 JIGx6NdnY6QL6ANp5g/lEe5nAR49ouvnxwN2a2544pea5s9Qq9oU7AE1t8usvyUAbUz+t
	 orktX5duiOS/42G+E0jmdhCwpj+W+A8nJAJj1id8IM2+Pn46STV0V0IfWbi7HxW9prUtj
	 8zr0UJoonGLvNfno1n5roh7ymjx6g2ryUK90joUNFrWULRohRK7THWUri3khDd5H8fUF6
	 rD0U6oyqe7m8dmZn01Jrwoz8vVleAy4UmmjkFh6UzSbW32bZ3GP45wpDETKogWluBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QgNj2gv2;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D82606A327
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 16:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D82606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QgNj2gv2
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55b2b09e44so304973666b.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 08:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092999; x=1797697799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=QgNj2gv2TuKDXCju5YKM/t3TlhJPoi04pIFyqWkQ7U8WQ7M2O4JQsSWyfAK4vn5y54
         t88Rq6c7exNTVDe3taeM4uE1eExFlCyvp3D49Pu9lhcHb3DLb0GXZveeYhfwWBek9PS7
         2nZ1ybdDmI4voYQ+HSu2pMbnO9a+dJRgsSm9SEtCYSGro9dlxzDlt2dg+DY1Jk/HUoUs
         wwE+HP6Ny1g/CbvRah0IEMF+zEO+1K3zqu0INjDVS9f7JBuqIwMqFOiwjF8A3kKMuZ4e
         RicojKRIgok3fbtPW1T1ZRK3vrqP4VAjHnKwehDzeMRBpVM1pIyAMFpcYd+T3qghOL5g
         wLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092999; x=1797697799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=26SmRTFFyD+C7WeZ6DXfMR8slqcnF/jWNvROFqBvQzUBB6DDAUMUr49ckP6gTnH3Lz
         +oA+VZPd8yEjF2B8KtmdVCnkQVwezgWv9O5sOeBDz4lF1PvlGODeRGZ4bcEGaYGExMyf
         SIznaKyUH13cXmZYihyCpzcQdT2gagQ+cV4lxVnChJcB8O7U+08pNn0+aFdLCbMmOqs/
         QHBZ4aoWAEp5/r27128AhaMOCw2RRHJAiUmgraIjL6B6EIV3yPBQg/oTcfAZR3xtGGHF
         jh0xwtVKtqB2bo8CHqBq6U7Y6owhaxQK/pMLCRrlJKEbPi/hE3kQJNrAQML0+l67iuD9
         NaYA==
X-Forwarded-Encrypted: i=1; AL+hErE+BZfA//opaaT1vgooOwuupcKG5LpBRTDAn6ZuC66Nsur2Qsxya7RkpICKEC04fB0No6NgcCR0WkOEUmAz6ds=@vger.kernel.org
X-Gm-Message-State: AB4q+uELnPCNBJvn1OsR4bfuib6cxu1gaS7s84R6beY1aaK6o/1xExq5
	7VWOjQsBHrbiedTWiZrH6qpHUHO6cX76RLxZq4EHcOTEeUtUPAVkXeJHx3O3LgC/vg==
X-Gm-Gg: AZFdTZeBhb8L+y2DoaU51ZjrFgS2rYzmb7vQpxmW/4dojEq9sh5/itcivmm5TangF+P
	VuVlPUdc/ru9PudEPCA/TpTvOAjOVvu+7zH5N2PYE5njDFX94xLTo7EndgA6kUzuqHPdvwgrQkb
	TQiRhOL4+NhL0DQN+Pe+0OGTGy93M8JbLUHidDlKgr15HcHCygi7WpRLr0sj38kcvGXOg4IOwPP
	RPG42TKaRlrFSwul1xSLIaVSESH5QHsFE4kDxdseruPJt50mbjn+Xd0Q7QXP27NO1dzVUDD3fWi
	txRZufX4kXL0LxFMWVmfiVbMJa338rL6PbwzvNJXghoOavD2fyUlpqSJx4wlb/PTThBxKAEEK1S
	Qkn06ccFaYgejBEYBQUs73rVecG46wxti5A+dl9W7SK/X4XlERUTMc/osmPiQiV9InmHV+ElI4x
	xCmtAkzoovj/z/9Xu/Ir8rNaMa9Y1k+wUcfOEd11qjBgBnhb1RTYl8Q3WM4o1fKxeqI/navfwQr
	Au5ubmYCNBFVHvPfc6kGpsEjG5/63v3cyFimQkbVAgbKxBXFVkcatqmJV+mWw67d6oP+Ug+VryC
	pneS/GQ8nnuhcf1VxkkwTiPRBfgOV6NzuwjuDjALOgoOttbe0ERbEbUPHh18r7F6S2hK09i3dJx
	e9cEtzFwYtGg//Dlg2gQFUfn19JzR91cVm6F2p3g1EbGsKXZ/Df4T4cVNCPRwHf/GtWdHk0f90S
	VY0067fnabUMHtw+mgI0wc7sCPDHKOhhs+Sir3PeFVB+RmDIRbHyrvsfbzKW4L6Zi9HtQK5w1vN
	2nYeCGiJe33OnUlFhGQrUg28GUv+Ts/TZmfylBVyJM5Fytgu3dFYd3vHDrYcOZcD2nVVIXo46Mg
	OsM3dGIMIPo=
X-Received: by 2002:a17:907:1c89:b0:c55:699c:f193 with SMTP id a640c23a62f3a-c55f3c22cc9mr82814766b.48.1797092999391;
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:58 -0800 (PST)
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
Subject: [PATCH ipsec-next v2 0/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:51 +0100
Message-ID: <cover.1797092914.git.julius@bairaktaris.de>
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
two new cases fail without patch 1 in 3 of 3 runs (180 to 413 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass on both kernels.

I used Claude (Anthropic) to help write these patches.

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
 tools/testing/selftests/net/xfrm_state.sh | 70 ++++++++++++++++++++++-
 3 files changed, 79 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

