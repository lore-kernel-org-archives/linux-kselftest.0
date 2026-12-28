Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496481;
	b=YipJjRUzra7E1NQBXbBy0+DEXv3xj2vDYNqm4ySwSk0FJSYmhPFNxDvBg5fqCRiiYsfP
	 /BbeN7EMtyuRGxBM/spxTjNook2Am6K7DMfZ7kTl5ZtjgPo0w4b5L9UWHDFGMjCofQSaU
	 jy0hdOK9jqjYmY1PLGKcMImjsaRB/TjfP/EjMQPZXGqw8AKmnip728IwIH365ZhejjV/D
	 uroK357HOZTkyNIb2L2r9Yq/R5SOt9zs5J8ZuDeKz39dhJ56zNSyCcqT2j43IeFelLgn3
	 KfR7rXBUB9WOKYvRuiXsLByRZfHTCSgA4RW3m4dSlEF7DOTD36BmU6hM48nRNgbx25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
	b=Wz3trRzpupqzYrJTrRhnxF0fOA7kwLz3V2Qxqiwlsf8g9QBmJSVr/iEVGCeuCGgLmagr
	 PjxgrBVx3tPsld+DuIl0r9U/wV4fby1glhLKWcVmQlBGbnHW0Yuu6EOrZVbq46aIy25i3
	 8z3jRHP10QvvT8ctH+1UagDrIMp7tpBNhlpb5Xsdg6+5CwSLZOEAxhiPxQOu+f1COavs8
	 yWYFg1i6MlG3lDuC5dHWSVP7vHAiRU22U1XGTmbOYoseWhiZJcMl/z1ooRVonPnETS7gr
	 VUoi5GHtRnLFAGFPIc+ZNT81LbN8ml4Id29svSNuFZ6NHw5msi5LfDTsxpsuxazcvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8186606A684
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 22:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8186606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56077245121so88686571cf.3
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 14:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798496480; x=1799101280; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=qEgI35smBJ47hFBHKRzHRErBUkmKBal6e9PgMTWeNMlSfLx8KeKj81OVhJ2BcS8eXW
         PMmlPA40VJLc0WulNWqpVTY4PtMerFHgR0FpNc04OHeKxDugd3IxkAJpx5I8SPMdpvIR
         s/0GxwzmESza59QnwrgpuTKyXXmNZSuLIM8qmrPFbPBVxMSiLz4bEM99Jw+gz00gbzCG
         9HITl+4TzWprlQ3FfFSiXoH1OumvRfWss1KJvM21xl2x2m+Tro8vy1enRL/ZaStL+Mp1
         RbtRdtNLeFhBDvVm2XRaxB0LABRgIpMvucgoGR4fykseqZW/ArMaj/Z6qlZ7x+T6alqI
         D8wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496480; x=1799101280;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=oqYpquM+A6gAx54oEnt32xYRS27LXU3tWCqWJTtvj85eTaXSDJYVbv0/lQQ9GD3wkD
         RecXWApuucbT9xs4SdY8jCu0ANFS9yGH+UNRu7uRko+bklN5/VMZ0OA877C5ORoGzsBA
         j8Y4n37rFGVRXo+f2SP9R/xLzSBYrTP4znW9OCKASS+XApc3o/0uwMB73zk5YdZo8/Zd
         QqOWtRkos8B3n9Ktt4i4DmZs98Fkj1SYowUnCHUkDtJwh7Hm2hnp9Xn1sLlD8vS0UtQN
         oOXP20bU4qlsxI3ZOY4W6G/5lhKGKRk9BcGLnAXbIxEGPKcTLSvJm6zIAxlECI/NMbYO
         JHjg==
X-Forwarded-Encrypted: i=1; AL+hErG1+c41fea31fqGqOVdKia1Msze9byuehMOtdN4Vs+01QsOYJby9XYrNAgM7tSrQEGZMqCuRUFpGyMMhMT7MHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgUgjpRH42uol8EVhlm/PPwMPWnLAdkMTRzowg1PieumK76HE3
	IJEwXdXZGrmYnTxUp9MbVQ7RP8JVhSPeWmu6ocgl07SF28h8i/quLYq8sG44kmzu8P73IhmLNE1
	K+nIF/jJ/fw==
X-Received: from qtqk24.prod.google.com ([2002:ac8:4798:0:b0:560:6faa:7e0e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:9010:b0:560:52f3:4892
 with SMTP id d75a77b69052e-5608f4c3dedmr292159421cf.26.1798496479395; Mon, 28
 Dec 2026 14:21:19 -0800 (PST)
Date: Mon, 28 Dec 2026 17:21:18 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
Message-ID: <willemb.270d08d528564@google.com>
Subject: Re: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone() result
 in __skb_tstamp_tx()
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
> under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
> sk and zerocopy skbs with TX timestamp.") added a call to
> skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
> existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
> skb_zcopy(), a failed clone triggers a NULL pointer dereference.
> 
> Check that skb is non-NULL before calling skb_orphan_frags_rx().

Are you sure? skb_zcopy handles a NULL pointer correctly, after which
skb_orphan_frags_rx returns 0;

> Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with TX timestamp.")
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  net/core/skbuff.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c8..d1fb82f80bc1 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6200,7 +6200,7 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
>  	} else {
>  		skb = skb_clone(orig_skb, GFP_ATOMIC);
>  
> -		if (skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
> +		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
>  			kfree_skb(skb);
>  			return;
>  		}
> 
> -- 
> 2.34.1
> 


