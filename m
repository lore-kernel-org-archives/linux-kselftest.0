Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825277;
	b=OU1rFpdzUBLzjZ2uKb86nu7wUMENLxMHw9+3BIAnH3vPTeo5FOPBp88pDLchtkPILiog
	 733IgfapSobzG9FRLaXdmS8muA6BwAIFE53GeHdzGl11PDubqSQcSirgGvKCYpDMtgIXg
	 s6DpVZ2RNePlxS2d5DGG8qtMFvdJZjyoMIism6yUPujXmQx25XW5O19mWU54YnTDVyo/x
	 tLTDzDuPnLu4rOP86EAY289ruK+IO/Axq5LWmO+qc2K1DzLqte3lt+L3kY2desA3EAsdP
	 yjIE1DbVKDH9yAoiEUPcLiZc0Y3+KDdUJkYAOmtwueKoo3HNltVEBsjNky70E4PtWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
	b=qWD/qh2QC7QRvhFGaxiw9qhm8WMbYEtLBZXuoaZOPO6Tc9ESyZFWVNI1HZvMCiadEb1r
	 Vt9ycvT8/+dvWrhodjOBR6ASTiQipVk1UxuMP0uIPD96DFQ+40m3mghT0lzEyFEcKJb5L
	 03w2Pvfeot/N8bKCNKA87JSpMQv78VrroSkj+JLyMnG2dFQcwhDmWbstQugk86htxEgKJ
	 EOzgBBxsI/yDnyzyqlTmFXlOnr8zpW3Km6DShuju40IiMeDq+af2hwKDS3AsW80Zotvfn
	 S2YannA38f2Mvs8RZKiBK99g6izenAAmSLh1qfoOnI6QoshD0lYn0zfGOgeMsO6wmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Zo7Om9qH;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AE3606A32F
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 14:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AE3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Zo7Om9qH
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so1301625e9.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 06:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796825275; x=1797430075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=Zo7Om9qHirh340g2Px2bs4D5kU10IwRokT0XbRRssaBEV2W10zXiyBI97iLCUx3cGF
         ukihYKx1ugWUICpF7WsynCqRaMoZjJwQjWn6uWpSCPpezPcboUltFq4xIanHdUaajV1z
         cFEcbF7OWtL0vjx7FZ8TZUFpV+VcxcED79YZubXWl/0ESZSm/B9Qwvg5oq59h4VUYrWQ
         oRXLlmsaswTgCM2n1utEX969CYe8J4QzmJRtAYfrMowJnwkKaISdB0ORCd+rGDlH48FH
         Hnac2/b7eiQE5D/Z5+TOLpBfZKthxtELC1gqoBMomcMKfSZ2OYoWdSZkSM/4ImMkCE/n
         7xvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825275; x=1797430075;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=hMEzK3/it4alA2T5tkeLIExzidM+wvXke4tshzu0liaXyj1OP6HC4/+YAnl/YGs4z7
         LJ0gSpfCrIkGuTBYcg49lITO2ZLY4w1+qu3LZUM6GJQZ68JLirI/kkZRInqyEith4Xbh
         s/+PYJqH2L0EOWItX8KUvBxh/J9ttoKmTyS2IQUh708uuMVmeZAxn8tHmOmXVgrKR7Qn
         plZdQ1saTudWkeBCZXbuESVt0SKSm+G2Wz2Q3P9OmDG+58MaY7vHtdhEPR+BwGC6m/EB
         2zm4xpH+gqP0CGuU6aEChzP44nbSUHOLdzm0ZqNzpjaVuFQe6R+h1IEwbztzpS6dAShJ
         +tFg==
X-Forwarded-Encrypted: i=1; AL+hErFvmna1s2wtZiucGps0AhP0TkzAQEbE/FGiMhq66BnX0zlhwlZy6zos6WSwTIWtcbXB4jOGtsV8vS7UXO9E4fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rzxo4bXCB4QRoMhRejrsmPgUln9VSm3XFYGHH+PpmZXLTWwtY
	Y21zh+wTpADDO0ObRemxNxYImQzi9S1YkWVzHMUXgGyXv3gZwyAmaq6qBVpmGxdDpog=
X-Gm-Gg: AZFdTZfGNwFC1MITVYUXGDVVTcNSRio8QKmYX+1gprMgO6AUa/8kKG85Kq0bfD8Jr49
	Qo8am2JpRWPASClErUcbXCMZmu8ZE27QGiOPZRXZQIoXI2Lw/jCYoIBhZUZgVbosj91cJg31EQd
	z0oOCXSCJZTFnS4y6HECk2sZq3pBceIbDbwbkZ+ctWTr/ozHbdlrSlp14p8rsyAECb92ZQHGyKe
	H6DVEbXu/ylhIv1kw/fdG5mSt1y+SUz6/9uxPAa9L1WP5w3Ouek0S7Ukcbx9E/CzTd/psdF8a3W
	+KHQOe2ZAeuAFOStZyJx9pj66YKC+vurR+nkGfhrsCBMN9zeYDzGFL8AeHHNYDliHzIgWKkADIN
	IXtQm/vACsJn0BI+XgPzS/dJUrO9YNG/HkIRfLCVUg0l2H1mzBzFEfCg+KXWV8k01w44nCa2hzC
	Ym3ffPtjYg/HoQPBNSfygpogUl235ZVh35dhirexgcIWnAUGwdqehF6mDwuIylvHxjmNqV52Euo
	0CwzsHi2VYB+96JLolg9falrdRcVm+Yhw0C3n+pgcxDnw5c3it31HPIQNxv3Med/b1tkJs6V7qH
	Ff51mBgUqy+X1lIrtX044H65HLEas1GRcBCDrTGAPn+wComjsy5JWJHRjJHcnVA7iWMraJZ0vsr
	Jf0MJ
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr19514225e9.2.1796825275113;
        Wed, 09 Dec 2026 06:07:55 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d05415sm38719235e9.12.2026.12.09.06.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:07:54 -0800 (PST)
Message-ID: <946158c9-fa70-4806-8034-497c37468d46@6wind.com>
Date: Wed, 9 Dec 2026 15:07:53 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 09/12/2026 à 11:37, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete, once after
> all policies are unlinked by a flush, and after the replaced policy is
> unlinked by an insert. xfrm_policy_delete also runs from the policy
> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
> run once for each expiring policy, so leave it to a work item, which
> coalesces the expiries into one walk in process context. Until the work
> runs, an IPv6 socket can still send through a route cached while the
> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
> atomic_inc, so order the unlink before it. Socket policies
> only apply to their own socket and are left out.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
