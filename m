Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680662;
	b=RjpkYx9hOlYhunbAjSUZR6J5J7m4WV5Kvm+xER0ZcwijjKAVqOIzsL+xiAiPjwpC5mY3
	 K8qezigRQDu9IjcKgRzxU20IcJKeb2ikb8mSnO3R2nRae6D5UvoprsLHyOdeZo+ujrYWs
	 0L9p9eEOZtZCT0dk3+Av5ORx8HW7PvZSCINSAI7RnCurXBHUVYpkvOUEwt/Iil1Mixv+/
	 gSSBGbzJqY7xK1e45oLmWNKgvT0xwHYDP6uN5EfCE6+oj6RFOUsLnGHI1OIf8sNsR9m9U
	 ErHv33MfnqLqvoh8PVyyXTkmRdMWzPU7TOIYX+naZXXbloPuRNTeSTyu/3969eeaCyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ah5TKWoK0tFdOi7hrTVAnfKVzT9y97yEsGoDInS1E+o=;
	b=H2khYM68O1iwASraaEa1pvhob7lGLbzo86aS7Zm30awqlBTykUsq8Q6Pb6n+SWJDCMh/
	 mizoGkzERePaW4nYgd38SBx/edZC3WbmxMEXkN4wIsRV/6TXLu9TzkKgnz7PZWkj4sXAj
	 uJ2gR5Z2RUsyI32XGp+P8gJu1x93vfCbq5wwXKYzpvLCZxNpjzm6FeMWYYErc1xaw+xlZ
	 FkHtwPZR0IPXuNSOVm/gS8KTBBBQlgLFVrxK1YeD4GcfblWIpjBFEPF91yQUmZjXQvRvr
	 e59YvSbX6Sq6EI/HTTexl3ngd24s2n7FR88/g8CzHX0uh5Bzn68yen9DO5UWDt56lww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLHcBoKO;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7009606A688
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 21:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7009606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLHcBoKO
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f045e399acso38178935ad.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 13:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680661; x=1797285461; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ah5TKWoK0tFdOi7hrTVAnfKVzT9y97yEsGoDInS1E+o=;
        b=MLHcBoKOvFZLN79ldtwOcqsziewic0jRQx4ouRCdxa4Za5l94d+rsOewEOT3ohYa3v
         hj0oHiXrvGRl4JDSGNPeo+8PmCxJ+ETeceJU+JCpxXX8TSmjLnvTM4/+HgobKhtaACOm
         WCtQmrZnK71DqKZ0jFL92j5WWn8qY85lVkcmWdKdNvIF7mG1CWRzU9R4E0L2eqsJ4s+6
         9tbBliOox0kVrKr2Ow9a1p5rt2G497EqEoUwTflquaHuQhMkc+XuHbiwIiXf/vlgSZVS
         bOLYaAAzUfMXpoBc+WLqEeI4/AEz6i3g7fvwmF7vgSuVb4i+jeBrGKz4GDNCRykTbH9d
         9JNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680661; x=1797285461;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ah5TKWoK0tFdOi7hrTVAnfKVzT9y97yEsGoDInS1E+o=;
        b=er/ToXc9YbMyiSwyTJGrMPJVDlDdDG407uMqDq/NUoZU/1FlLRfsNKnDyV0kNQe7Nu
         TBRmeYdrTzg4RWBpoLo029hiXhwjmwTxA6bl7OJnVsK7yst7sI1HTFih3bC9ucUhK8UN
         8/WdiOX9gEBdRbgeibyHGZM/GDGirFxH/ZhoQNOwgQxxhCHvmflAlH+jSXwI4y79r4Zl
         R59rKEqpnZ/9zchPJy1E5kIzkr6UKtzrruRW/fNot86dBDB92uxhATOZtTXW19Z49HfI
         zV5sU/cIByFLPWdFAat4p43uJ2HJCunIsfYIofNNzw3rBbTgBArKDVPEZV5aM6Us4aeS
         1wJw==
X-Forwarded-Encrypted: i=1; AL+hErE7U4KcRnGa8xFhrl2gvpqRd4Lu14+386DSC2l75mATUsRSuRTCuZgMWLeIAr5nuUrQ2p5397qjp5BhRLf/owc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqy8gMmer1aGdEPQPqjtA5uyhxPn+Z+aL3LTe+17Nia2qThh4x
	X9SAuRupu1+T/2JIp3r1y0WIUAu8Sx9HAyOCJUZJLZkedX15KjdxutORIvs2qwgcZEdVlVQu/3q
	raA==
X-Received: from plpd6.prod.google.com ([2002:a17:903:1b66:b0:2f0:6688:a0ac])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2a8b:b0:2df:aed3:2ac0
 with SMTP id d9443c01a7336-2f1ba135b59mr125991745ad.10.1796680660889; Mon, 07
 Dec 2026 13:57:40 -0800 (PST)
Date: Mon,  7 Dec 2026 21:57:38 +0000
In-Reply-To: <20261207215739.3458898-1-tavip@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207215739.3458898-1-tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215739.3458898-3-tavip@google.com>
Subject: [PATCH net v2 2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Octavian Purdila <tavip@google.com>
Content-Type: text/plain; charset="UTF-8"

In tcp_zerocopy_receive(), when copied_seq lands in the middle of a page
frag (offset_frag != 0), the loop breaks with zc->recv_skip_hint still
set to skb->len - offset, the entire remaining length of the skb.

For multi-frag skbs (such as GRO or BIG TCP skbs), this overstates the
number of unmappable bytes: after skipping only the remainder of the
current frag (and any subsequent unmappable frags), the remaining full
page frags in the same skb are mappable. Returning skb->len - offset
causes callers to read() the whole skb instead of realigning to the next
mappable frag, and causes tcp_zc_handle_leftover() to over-copy past the
frag boundary when copybuf_len exceeds the remaining bytes of the frag.

When offset_frag is non-zero, compute the remaining bytes in the current
frag and scan subsequent frags with find_next_mappable_frag() directly so
zc->recv_skip_hint covers only the bytes up to the next mappable frag,
avoiding a redundant skb_advance_to_frag() walk.

Discovered by code inspection while investigating low TCP receive
zerocopy rates with BIG TCP and copybuf enabled. Reproduced on an
unmodified kernel with the new tcp_zerocopy_receive selftest added in
this series, and tested against it and tcp_mmap.

Fixes: 05255b823a61 ("tcp: add TCP_ZEROCOPY_RECEIVE support for zerocopy receive")
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/ipv4/tcp.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index b94d5b2d77daf..83f6596370571 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -2291,8 +2291,20 @@ static int tcp_zerocopy_receive(struct sock *sk,
 			}
 			zc->recv_skip_hint = skb->len - offset;
 			frags = skb_advance_to_frag(skb, offset, &offset_frag);
-			if (!frags || offset_frag)
+			if (!frags)
 				break;
+			if (offset_frag) {
+				u32 remainder, left;
+
+				remainder = skb_frag_size(frags) - offset_frag;
+				if (zc->recv_skip_hint <= remainder)
+					break;
+				left = zc->recv_skip_hint - remainder;
+				zc->recv_skip_hint = remainder +
+					find_next_mappable_frag(frags + 1,
+								left);
+				break;
+			}
 		}
 
 		mappable_offset = find_next_mappable_frag(frags,
-- 
2.56.1.987.g2ec0ab4260-goog

