Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467887;
	b=McL7+Vs7DoJ7eqStTY6VWq5JmWqNKOvW31aduM97QbkL77GSS/zvDKB5nZABRHvSJLEJ
	 Czpyyn5qzHZQeDQdq9BykIr+NqClxGvsEP+yrS+Gu/559BT7/2J1rjfyZSfNp7X1XWwU4
	 j+XoDekgyfbEw/6d2sKw40+BMPpnhfqlvXHZBL4zmcjzUv7+mYKQqOxUy0YSGSa+ovAfK
	 XrJfCQ24H9pe2ltx5Lv3PkE2WRwuhJoJMdXrlkSGG89fuQ/2MlgeS4GA5GsGUWm2PfL+k
	 7brJjgZGJOEnXsa4+eTpcDhY3F4SrNLcMCzK6o8jA8scK7Da+uysasa7inUgJqrq/Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
	b=y0+CDSEfKsjim5y0R2D1YsmyaRkNDlL68bQ1QNioLM2S8cropMXD5MnXUimRr++ajFCg
	 ghkYo2z0OiT11c8cjGkcUJ6ghum4wqoEhNQDTNtp1LyDpakKiduH2TrT/csPseZq2Ud9M
	 0Se636LzCv+zsn3Plm0PGvNQivm7EYhzBx1IEN2k9EIic17UK9mjAXaNtDToC3h/UghLc
	 He1Q9JnN/+SRQKDUZH2fbEiHra0AmoAXJzlgZeEavkc2Etpkwpefc+sUM2FyEZ/4Q8CGV
	 yLaNHb07/wMera1o6JCvJyxU1vReKNGsa2sB9dO04rApjN3+akEVME/9n8mXfv8qyrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kLRe1lgb;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809AE606A683
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809AE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kLRe1lgb
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so6427502a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467885; x=1799072685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=kLRe1lgb+pqDRtHfe//qSy89h3xNuYNLtCxs1UVY+HO1mxrE16yrnRh6WtTnnlD3R/
         PBTHMikDBNcEg6I4/IYwSlmsSdbIbmRfqUCC5q6V2icPoruPjS2PG8ld8d9veHDlnMpB
         H6Jpl7BXVIsymZa+EKEWaOeqrg+emeqVsn9um+QgBFJfbVoKp0kFqeFI4jZCWlhuV/t4
         Qr8OV7yR0Vzd8TNvb0ck5o5bJiaacIllBynMx150MG+eU9a3NC3MFozuTdzeWJjcoTx+
         W0bDLPLq/lKAuKDnu+AZnj8O0YbOoNh5+xYzQFj2JB8/rYQDzznHEw+eL6pNpIoqkfYO
         tUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467885; x=1799072685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=NdW/J1SDwSasCybGByRc7GjMwxRBwyqF1EZkVyk2MByY1vG2dJ+KE7tqGTHrlP2mbT
         MBXb9OlR8YiCXy1U1lll5ycAskqvu+KJ7faGGlBz1CBGk2I/UlVIJ6JcEVptZ4FirSoF
         Ydb1XW8b8DOFfXyJWTw3yIAKsDf1u1j1ujCgAi8LJKBPCJ5WbeLQVV1/ySNtTd6ofkjR
         QHSvuZcAin87fSZS1dXq0wqIu4uby6eqcxaYf0C4msq/fkkJ2LBGPMSS6JkscY4EMMSD
         thejwSQz0QzSLMUddYj9MuXYxXkc/GU47/ARVfy4KHBSNu+DpOIzULM2mIrcu0rEv5Ry
         00IQ==
X-Forwarded-Encrypted: i=1; AL+hErFlj85yGh+Dl60o4EhZzRrs8zcAyqhhG1+d863G6Re0JYqzYnJta3L0lDrbGZ1SmNmaQ0IhE0+PihvFWfKsGS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCXPLD12EnLIaLf0nw1GTxjkDVdEgJbe3rhBiYwuWKqxtlFWw7
	yxc375+M7pzwzQ3uTc0sg5e93Kmh2rcrGWu8KUC0EH0/fdgLY9l6t3cicicVZGresg==
X-Gm-Gg: AZFdTZcokiFd8EqiAZkWooH4Q+6eBdCdkGTDlZsCj1GxFIjEGzp9uiFDMKC9L9bHxr5
	QyHWPzgANfHmTahaooHX3zj/76CJdP941MbsbzP8jXaxXzRHPmisyfRPE7nUpRInzC2weBA30LP
	r8S4aW2ef5J1bLTpiMtcMj5tdBWPLX8NsQPrQ/TvD4e6mcfKsDAVyUG7lNGs6lDBUIbUkWhs+fh
	734KdAAHwoWlv0mQGI1EHpdyiXBKOupm/bzc9t+HpO+YMxpQ6/RSHhUveOFAoAsdL7uqt8ogsRh
	KVD7rISLRH5eSxzHgJ2LS/V//vXln8j8pZKM8BRp7xTf0gCVcV7qeHgGTjJSoxOs64kJ2Gfp4hK
	fWrr5DUOCT0BGFdkAi6j9UH9JBa1e/3OAcwzTj6edJAgxKPNhgcBRDSf2jc3Jl+rANB529ruYDc
	i9PAcvQCRGd8pGwqtMYmz7sP0QxqItK4meDhN9wJ3YiJ3oUZLWRVyahgcNnB8qOu/OhgqFT9ByX
	p/DD8mh2xabx28j2nrUXQmY448ZHjSN1sccH5fTV0TlZ1sVTIXMKX/dumqTurrlbeUxQ2nrFG5F
	1QZoeXON9DbUXpfB1ZQn39/WGORAkPs01/Drz9IjiGV4L9WNwwnBlh883R31DfGVAd9xLN2aI/F
	AZUOhCBcebiy5URxgfj6Iv6G+lSLWd0iTC5d+QyuQnzFq/I2xE0oHcGKl1BcYzepPK7Rt70S/Qr
	z8ZoVDtfUn16jV6irHgTtpZbvodSt+/rqqDG3P6LBQrPQ28x7taJ2u9jRKGc7qM4bseD3EnAvNT
	bJUnIjMD/zT4IoiPcigTybzmtovfXEMfAtvZv9zpNJuSbFim+jh4WyDD9C2B7DeaXD8Em0A+mYG
	CSMBh6SSSO1EY4ou0Ojt1+bDxkofdrMcyc9pyXrlPqEGK7tUadZ+D5d/GPYLxu4=
X-Received: by 2002:a05:6402:c9f0:b0:6d0:340d:307a with SMTP id 4fb4d7f45d1cf-6d2ff20bd9bmr10230944a12.17.1798467884730;
        Mon, 28 Dec 2026 06:24:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:43 -0800 (PST)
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
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 0/3] xfrm: fixes for forwarded packets on the output path
Date: Mon, 28 Dec 2026 15:24:38 +0100
Message-ID: <cover.1798466594.git.julius@bairaktaris.de>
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

Two independent fixes for GSO packets that an IPsec gateway forwards.

Patch 1: a BEET SA drops every forwarded TCP GSO packet that takes the
ESP GSO path, with an offload device and also in software once
esp4_offload or esp6_offload is registered.

Patch 2: a GSO packet that came out of a VXLAN tunnel is segmented before
ESP when it is forwarded into a tunnel mode SA, as if it still were
encapsulated. Up to v8 [1] this was part of my net-next series "net: keep
the TCP fixed-ID flags on the header they describe"; it is moved here.

Patch 3 adds IPv4 and IPv6 cases for both to xfrm_state.sh.

The BEET bug was found while chasing GSO drops on forwarded tunnel
traffic, the other one by the hosted Sashiko AI review of the net-next
series.

Tested in QEMU (KVM, no hardware) on ipsec-next 4d12fa4df5c15, 3 runs
each: the four new cases of xfrm_state.sh fail without the series, and
all 14 cases pass with it.

The inner transport header in patch 1 comes from skb_transport_offset(),
as in transport and tunnel mode. For forwarded IPv6 with a Destination
Options or Routing header that offset is the extension header, which plain
IPv6 forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

"xfrm: make the head private in xfrm_output_one()" [2] for ipsec changes
the same file; the two merge without a conflict.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/20261218102241.3268842-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/netdev/20261228142500.xfrm-cow-v1-1-julius@bairaktaris.de/

Changes in v4:
- Patch 2 is new here, from the net-next series.
- Patch 3: add the VXLAN cases; every case checks that the SA counted GSO
  packets.
- Patches 1 and 3: place the additions clear of the BEET check and the
  test case that ipsec has added since.
- New title; v3 was "xfrm: set the inner transport header in BEET mode".
v3: https://lore.kernel.org/all/cover.1797588978.git.julius@bairaktaris.de/

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Selftest: load the ESP offload module of each case before its SAs are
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

Julius Bairaktaris (3):
  xfrm: set the inner transport header in BEET mode
  xfrm: do not take a decapsulated packet for an encapsulated one
  selftests: net: xfrm_state: test TCP GSO forwarded into an SA

 net/xfrm/xfrm_output.c                    |  11 ++
 tools/testing/selftests/net/config        |   2 +
 tools/testing/selftests/net/xfrm_state.sh | 127 ++++++++++++++++++++++
 3 files changed, 140 insertions(+)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

