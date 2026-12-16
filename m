Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464417;
	b=sv/4W9ru4ue1nCPSgWInnOZc3anGOsMSshdXPaBJ/gq+IT2mfLGx7NfthoDgZkXB9N6c
	 s5qcJpdaUJ2i8TM6wp3tkv6ovemCi+sfq8N/3E1NSi8zkLBaH6P8Ij8mLHk12bxbqRx4F
	 vkmsO1BpFz6z7iIAfV0pc0ncDlOmPrIEyCoScXQPXNsFIJqfo1ivcHyqQ8NLBHfjMldaF
	 RsLsY2PoEEyy0fXMHfPXTyIch6V0Nj0b0i0N+ugk/365tXs6gZPqxzddeEZEP0tVXgoNf
	 aJmn8+HkP6M1IpGYxMtga/jWuza0FHTG3TGo+m8lLD3Z8+rTZI7tiQps1hzG5cGSW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EFLM9zbnbTdDYrByx4/2pu8uRMjVy1LD1VM9G2agE3I=;
	b=w5MvWtcZ0KzdWIFrJbAfOVn+Kxn+1rKbBoxXg9JKzRfkyH3slf9/YTHJwFlQKH5DaDv+
	 Pm/cb8veR5/CtajsaLosrZGB9ctZ4SWlhQIXRyVol/uDEF43fZvzLeRLdF9rgUPGHdkOW
	 qm5hNUJO/6Hb4wf9WiLMNq8i9byGLnn5ceqP853T4MdQlhkRWwIB0653Ajhy+iLAolv2o
	 W+fV7q8/K3A88gub0NdyujfMyaJSvRpasbicquv3a2377bntVvezXTXCKsz9fyIHgokjD
	 3PjiqzwFcI5HMYQWDdef8JoTZp5SgsnkXrE7IGT9B8Xbr2AUU7ilHznVjO8zPHg823g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=erO7+zXQ;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E2E606A31D
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 23:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=erO7+zXQ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so154230a12.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 15:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464414; x=1798069214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EFLM9zbnbTdDYrByx4/2pu8uRMjVy1LD1VM9G2agE3I=;
        b=erO7+zXQrwAk+5B5jV5CLVrUA1RfGW1X98zqcU2Ssv6+5L9m/30xh2wcMjxeYtWcjW
         NJ7/sGba1XRwSiylqwuM408SoH9jTVC0jT05zF9Na+ByfM5wg0AHktSHrnJAfefl0MFH
         U1xbqlY9bQty4Q6wqQ3G3A+rXsbBJPUQMwoPpBT8+bQDnUcSIbe4Tr3k31SzgeNU93n8
         +dvr+G6lIHXkkDDgLbrrLdfQeGjLPQprYTLqhJSG1QvSUyIHjEpGuH3G2h22bekjg6qj
         cmXJRzz57WcienM6Dd5tmdymASjWHRR7PsG+e5H8N65hPhieJ77lQDxhbO+XfZdT7Vid
         u7Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464414; x=1798069214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFLM9zbnbTdDYrByx4/2pu8uRMjVy1LD1VM9G2agE3I=;
        b=F/1VfsmbnPou4yJV/p1jdlJ2Dpq2fI0luiu792SidJl2FFjr7d8tIpsnbIdBDpHyM5
         cCfI5fdx3P+VNO1w19Zxxb2q9klYpAJblX+Jn7lCYsG6XGKB53JFd+2ihR0eKM7HDPYl
         pRVaoyw9oI4P8s/UEumyuI6vmUcbcjUBqBbuKqIvOQM1rSmeX5yl3yyNzrrqcgZ5/btM
         Us6HXFtTu9gl4mMVagHJOFiGUWseerCAHC3iE5gXR1Kiip8mPfNxKyZ9g5KSFJwA3u41
         6n8hmWb7+l+CKldRNKm5eLuyxGW5p3qgkwiue4kpEpuP7iD1WWpKaijAaIc+/pLHXAic
         k20w==
X-Forwarded-Encrypted: i=1; AL+hErGhiYej2yQtGw5hasgPJmg9t5R63BF0tCa8X61/iUTT/SfD078o7yylSE1Mr48BtYpRvDrUIbrGKgkRTsq6qU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZd9bL29ITe52TbwrpYOGqMHnHfysdiXTvS/nmQq6gtWrjxS9V
	zYoVkbpS5/nA4aqRs/mgwAkcIMUsQc5cePzcCjw5MIbpWIH8F5cJQNAEZPqk/aOcQow=
X-Gm-Gg: AZFdTZfaQhUnM4VKGb1Wc1Xr8xUnA4OUJ9bTP0V5Mh4AdHvgUQF1WHHJZIDfwVFkHui
	ADaE5S6QxGKBZYFitiMemaOBqvD+mfNr+Wz3ckWvRnmzTnQmPcURX/OkrMhh3mCYquSpIbR6eqM
	YPqC7D62VICk0ks2mXYYAVHSW2glxzhAIH3qqVJgVvnSLgA5W51cEcc4XxoO9z1rOZ+y4NrilD7
	z4XTaKD5QNJ7u989uZFvtdYqXrFVnnpvfvS0byzwsCdC+oaxX3xiH8v/numtD6rS9TGFVn80FWJ
	b1L5pvLI8wXHkUcl5zuf5gQpQefS6Ei9uq0vWCyiSRX7Y1578Ehm+safIwMOdepqo/Bg2gMZoef
	O4hjIBotECVlwrHDR6MW8OiaFOt1ccuxrOGW1Wv6eqUNME6scn1bO07PBOTqgp0HpugjOW0Ci2z
	abzbbYfCKu1Y5ydP5xXgqObBsCDc8jgdykWwy/cY+9InFYlcT+2h4xB04mxdtmPEmwwVcSvOcyZ
	Z0j+jZN7RxiAvAGbG5bQivHt5dxXPE1wtYZ2jpuTnodRZFnkROwBcBE/KgORpfYdxNyNzoyS83f
	ce7QfTG4JHGM2oI4qV64IrkYr8hYrOb5bFW/BN9mU5heyBkRv35dYRiTx+jDVIKm9WfR
X-Received: by 2002:a05:6402:1e91:b0:6c1:e2ba:70e0 with SMTP id 4fb4d7f45d1cf-6cb3576d43cmr62758a12.32.1797464414465;
        Wed, 16 Dec 2026 15:40:14 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:13 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Slawomir Stepien <sst@poczta.fm>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	kernel-team@cloudflare.com,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [RFC PATCH net-next 0/4] veth: do not copy a kmalloced head for XDP_PASS and XDP_DROP
Date: Wed, 16 Dec 2026 23:40:04 +0000
Message-ID: <cover.1797463846.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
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

The tx_extra_headroom series [1] reserves XDP_PACKET_HEADROOM in a
locally generated skb when the veth peer has XDP. But native XDP on
veth still copies the skb into the page_pool before the program runs,
because skb_head_is_locked() is true for a kmalloced head.

Only XDP_TX and XDP_REDIRECT need the head in a page, because the
xdp_frame takes a page reference on it. This series copies a kmalloced
head after the program, and only for these two actions. XDP_PASS and
XDP_DROP no longer copy.

The benchmark runs on a Xeon E5-2640 v4, with v4 of [1] on net-next at
b297340771f7. The host sends UDP to a network namespace through a veth
pair, with native XDP on the namespace side. All numbers come from one
kernel, with the veth.ko of [1] and the veth.ko of this series loaded in
turn. Details of the artifacts are in [2].

test                 [1]        this series
XDP_PASS, 64B UDP    239 kpps   257 kpps (+7.8%)
XDP_PASS, 1400B UDP  226 kpps   251 kpps (+11.2%)
XDP_DROP, 64B UDP    412 kpps   448 kpps (+8.6%)
XDP_DROP, 1400B UDP  376 kpps   427 kpps (+13.4%)

Patch 1 keeps skb_shared_info aligned in skb_pp_cow_data() when the
headroom is not a multiple of SMP_CACHE_BYTES. Patch 3 needs this,
because it copies the head with the headroom that the program left.
Patch 2 moves the xdp_buff setup into a helper, and patch 3 moves the
copy. Patch 4 extends veth.sh. Its XDP_PASS case needs the headroom
from [1].

When the copy fails on XDP_REDIRECT, the target that the redirect
helper stored in bpf_redirect_info stays until the next redirect. The
same happens today when a program calls a redirect helper and returns
XDP_PASS or XDP_DROP.

A local Sashiko review found that veth_xdp_rcv_skb() keeps
skb_shinfo()->meta_len after XDP_PASS when the program sets no metadata.
If the program moved the start of the packet, the old length then covers
the wrong bytes. veth already does this today for an skb with a page
frag head. For a kmalloced head, the copy used to reset meta_len. This
series keeps it, as veth does for a page frag head. Clearing meta_len
would break metadata that passes through veth today, so this series
leaves it as is.

[1] https://lore.kernel.org/all/cover.1796916434.git.tianyi@cloudflare.com/
[2] https://github.com/tgao-cf/tx-extra-headroom-bench/tree/veth-xdp-kmalloc-head

---
Slawomir Stepien and Maciej Fijalkowski's generic skb XDP handling for
veth RFC [3] also removes this copy, but it changes how veth sends
XDP_TX and XDP_REDIRECT. This series keeps the xdp_frame path and
changes veth.c and one line of skb_pp_cow_data(). If [3] lands later,
it can drop veth_xdp_copy_head().

[3] https://lore.kernel.org/all/20261110101941.1059662-1-sst@poczta.fm/

Tianyi Gao (4):
  net: keep skb_shared_info aligned in skb_pp_cow_data()
  veth: move the xdp_buff setup out of veth_convert_skb_to_xdp_buff()
  veth: copy a kmalloced head only for XDP_TX and XDP_REDIRECT
  selftests: net: veth: test native XDP with a kmalloced head

 drivers/net/veth.c                  | 77 +++++++++++++++++++++++------
 net/core/skbuff.c                   |  2 +-
 tools/testing/selftests/net/veth.sh | 40 +++++++++++++++
 3 files changed, 103 insertions(+), 16 deletions(-)


base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
-- 
2.56.0

