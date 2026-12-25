Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176367;
	b=1o9dwJ9+LQ2KR034c5rfoLCtGpQ6yh15/Hn4svL0xNn62rupqxeEkbBU3j28o2PzX6bZ
	 Enw7/XJj7Csvq4HB6pVKNeEdwR2772rmsPEcOmQOlEBBSxHPBjCoy0+Mj7dO8o/78n5Im
	 CtJVegTUU8BoV6GIaSCd+bsH+pvECcz1gDjqkfXmU6OKdknC7PIuibeYh74yaV7STDM8T
	 12/XurplHmOIYdbxkrNFgIoL8Bm9n/Q2K30SlRVs6Wx1VcBFflBYhSsGTnV5AQMXP/35V
	 TxSmdt/zh5hjugBxAvq3ocKZKOqvsZiWsGyiEmSC6XMtRRjy5T8Dgri1TODL59dJoCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176367;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=t5LdNUuuwiorJRkW8qxfQPiMG8SjtGK59xhAiVxkgcU=;
	b=kUosJ+H6+1wJ/GHR1+/emhZJofDaWK5ENm6yRSBo+0IeIfgW00nZUTucbccVOTX9hxDp
	 8ZfCgVrCF3jQQIjw5n3NbYb0lQDGDelU76DzNxzw+sbVw6XltCXqwJz1Eblei0oYCTSXg
	 z8JtwaAp8euQteFek1Ixbgg6SvDfJ9DSvNJ1KHvoCaRHJEphhkxva1i2WzIADRX+VaipR
	 Q6a1NgY3pwKoVgciGNV2visEgQKpzulRy+nTQgAUTOHvmyIo+VVgY+CScIL+NclBN1Q2l
	 LooURTy2n+gKhydNPFHcmBL9dDmMIUbADVNnSJZ6eEck4vRrgUQXkOoq+9bhwTfZXNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PyV1oVI0;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB1B606A321;
	Fri, 25 Dec 2026 05:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB1B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PyV1oVI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176368; x=1829712368;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=t5LdNUuuwiorJRkW8qxfQPiMG8SjtGK59xhAiVxkgcU=;
  b=PyV1oVI0MxCj7/6G2BrGCiF/MfNiyMj/bdXZx4DpY+DVyFhWV/mD6qsS
   PMoEYewZlP8yeeL6Om1jz8WFZNNT+vwmsCs3YXqKy9jgRkYPLbxKmAfQx
   Nqn33siWuRS8ZqkKmpL1vNCW8LbGeLyTov/x2psox1ZCd4Hh5Kfpks0gZ
   0iBnalTMnwG5+f3mJrE3vtByxO9Yr5GouLokw0xR4yVB00fAzgPpXS4uR
   d9xHq7Q3t0cEyaW88L1ecyfLsgbvnR5g/FEqKF62VQjonLl50OWPjDnlz
   ZoWf53TQEp2yuUcIiZ6saT+R+8nXfdCuuNjC9RHRPMMV4r5A8lZrtyWw9
   w==;
X-CSE-ConnectionGUID: 3ajixNJrRrm16ZDTXshk1w==
X-CSE-MsgGUID: z2KSNbxxQAyZwK1iq3X0hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7133975"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7133975"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:07 -0800
X-CSE-ConnectionGUID: +FU9Yn+fSnGxgV76rkB7IQ==
X-CSE-MsgGUID: hF876SjiRv2/WL28WSSElA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324278"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:05 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:30 +0000
Subject: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone() result
 in __skb_tstamp_tx()
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Jason Xing <kerneljasonxing@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, 
 netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christopher S M Hall <christopher.s.hall@intel.com>
X-Mailer: b4 0.15.2

In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
sk and zerocopy skbs with TX timestamp.") added a call to
skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
skb_zcopy(), a failed clone triggers a NULL pointer dereference.

Check that skb is non-NULL before calling skb_orphan_frags_rx().

Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with TX timestamp.")
Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 net/core/skbuff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..d1fb82f80bc1 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6200,7 +6200,7 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
 	} else {
 		skb = skb_clone(orig_skb, GFP_ATOMIC);
 
-		if (skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
+		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
 			kfree_skb(skb);
 			return;
 		}

-- 
2.34.1

