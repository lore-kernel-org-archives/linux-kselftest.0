Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431444;
	b=o7OJS40RWyzFZAoQSWhTuISOJhmZItzFXn+HIvcXeLKSXD1Fdl65pTP+JeLcIDEbVJgi
	 043zFlKrGELtmEYThmVpNdHSL/XCkRoQ7DSxASBHuUCg085PZosK+UF2W7Q2dTINL1+q6
	 1yI/Jw8CbNeWPUONW9Z7NfkCj+TCKrRbMb8ZFOdUhSd5L5HQbum4Oj7j6Hz6ldaKkS/YM
	 Q9LT1L4vRY9CfAV0tb6GHfsk7aQLxuf2P94y0T6wTdgfEPLmnadIbRvsYC/iPS2angnI+
	 Q9jIcuv/IrutKHUy7so3aUwjey5wkrMVLGrvsQqBBD/mHTgg8vLnLiJxRO1gizZi4YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
	b=F+avnEqYc75p8Iol19f2wMFLqXOHGpOtH7brgqMyAsR/7HmREim4sYl8Mu4XWrCtx46m
	 i0cdJXr474Yh6d0GeFxBW+RDusXKflEzNIEOc84C5+4ysD+HEolq1FDZsBKi5PST+kkbd
	 KaRIGV/sT9q3XJ4rSIO5kdv6va7PPOzaVCwsnMuuWU1NkfSgjO6ozJWNooW7oM5o5yqSH
	 xZq6XN/E348Q/EVL0dFG+lXCBvLw7AFEz1H+McUgWcG89qgdVv131kcTi3pDGYDBI8B5q
	 6tUWiYjlBTVtQw3ez0D5N9A6yOSldcyK1lEzRrDBnXDfCpl/uqbr/jEpjHtJIc8jBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iscEOXvk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C44606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 14:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C44606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iscEOXvk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so2222985e9.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 06:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797431442; x=1798036242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=iscEOXvk7VBW/5iZEsaSWp84fWZAZ35b1P0RlPkZA/yg1D6SjgdX2slzwOuxQA1pSk
         aocO2AfaK/os3sOoqQPgssPrDikhYkuEtqbb5JLETjeFju3r8sY9Vb3Sk7wdggXfDxCw
         GNWvdELbq6vgUJifFn/IGwtMho3RY3NDbA5v8hQBGn0h9Vyg0HCgdiRsEKEQoSZPFJpI
         fync1PR9Bx9MAcYmUpcM1hrtLh3eZMxRVkNchrf27M53sqaXzdqu3C0Ie7saBeLm3L08
         /x19xyMkc/9MVIk/lnG6sCRvwCD/6mMIFKD4ZuCR6zwhG+IUYRwmdlvP+fxaZ5KSugE/
         8oBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431442; x=1798036242;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=KUb9QiuuUFOOJSmzB82TKpFb2g1yNGCBfF8M29if2lVLaLyaqLEr9nfszzx4PYSyvv
         6RalOe9/S+P00kzZY4Gh/J/G8tHOlzhyF4woLK7+zJEirFV8+Gs+B6LfA4EYhUzt1tGz
         Z5dFT6ZEmVR96FO5CNQhe0z676B3mW99jkIbDc8cSdqM2O5XSMzmpVyuTqagqSMq9pEH
         lwVylnp7/91Kq3l8/FoEP5BFhkTTPOJgo2ESfrc+sDFCgz7N5LLqi4DGWcrTFW4yn0uc
         dDJ9lZmvwEqLZ/GSdGpQtRtbO7DTh7SkHLjMLlO0kx/2/5u3HbjAXZD46mN1SmCx/GEf
         nhUw==
X-Forwarded-Encrypted: i=1; AL+hErERpiyJOTbOTQ/u9TZSGBstu6R6S8YTIqXdfnGgrtWIBILyVdniOBmiaFeV3s17S2UIYVGUfjXmh9Ai6+Uv7vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBuzyvl8hrwyj7UoChAyb4GvOc84jAXUcFgD8D1ppUER/Ca4X0
	Y/u2QcG3MC5Zm3j1Pnx+lJ6rNk766g98XHJsnUG6bJy8x88yGKVKlStbNMZh8Tedb3M=
X-Gm-Gg: AZFdTZfG8sD+zovWqSthWT2OYq1e/oX69cFq2L+X7/CueRkS3sOpYncnlOpWe8vFR14
	p00lzz3NgaNYztkd5sHrAmrPs1MYk2LT2OhOQHqekOVi3DVP7kHAWXYYwNJoit3L7iNOb4LC+Ms
	jxBfQLFo+Lq477N6+bAqSfKjKHJI3USKNL0oKPdGDHYOhjbRszL03j51WYM+cjRIx5ViYU1cCOf
	iSaEwhaF/RBWqc/5Z5BDBOe8hy8ymeJwuaAsKn+NXjqFMTEDJsYeHUGD3G1W4eNojf5utfmIUGp
	Wvbx65iTEIvWP6slzYkSpoqqMGRtUskdbMIqoOX6fhoWOqoVgHjCS7ECp2izhxm+nDMxe6OXVAZ
	qUffg0xiaPRUSFzW1tgV33pDym8g99sA/pU5fyB0s9OLJ4rq5+q1Nx6Gj5x9V8tzVQQEhCQAawV
	yq5rPpkuX8duawFmQV3yCBfFdCCNn7gMxkjTmaiJUhC8pPDF+VP0umHXlRcxfBY3gC9dcCHNxdZ
	IEbweIucqHlbs0RGjEPM08HQIq0bO8MhBpRfFCIviMOj4TAhG3gcIxDIxz3SveH7A9NvYF1tLkl
	0reFyVVoyKua5Za8uj+uOFMcRcaNTAtw1Mfvj5tOW75HZbn2FpNFVEU2E1ZCD9wpXn1qVZDbOFL
	6FwF0jrlUsL8AzlHlpyeG4wMjD2g=
X-Received: by 2002:a05:600c:c096:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bd92bfdae0mr43224485e9.0.1797431442426;
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm169213565e9.12.2026.12.16.06.30.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Message-ID: <a0f49fc1-8d80-41ba-a6e5-4e998bfc541b@6wind.com>
Date: Wed, 16 Dec 2026 15:30:41 +0100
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
To: Ralf Lici <ralf@mandelbit.com>, Sabrina Dubroca <sd@queasysnail.net>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
 <ayFWqb2CbFa7azzv@krikkit> <20261215163012.1029849-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261215163012.1029849-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Le 15/12/2026 à 17:30, Ralf Lici a écrit :
> Hi Sabrina,
> 
> On Tue, 15 Dec 2026 16:03:05 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
>> 2026-12-09, 11:37:52 +0100, Ralf Lici wrote:
>>> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>>>  				return pol;
>>>  			}
>>>  			__xfrm_policy_unlink(pol, dir);
>>> +			xfrm_policy_bump_rt_genid(net, pol->family);
>>
>> Depending on developers to add this every time they unlink a policy is
>> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
>> (at least not in its current form), but we at least need something to
>> prevent us from re-introducing the bug because "oops I forgot" (yeah,
>> sashiko would probably catch it, but ¯\_(ツ)_/¯).
> 
> Agreed, I tried to keep the patch contained initially (given this is a
> bugfix) but it grew with revisions and now the unlink+bump pattern is
> indeed a hidden contract and is also duplicated all around.
> 
>> It can be in a separate patch, but then there's a 50/50 chance that it
>> never gets done.
> 
> Sure, this also lets me address some of Sashiko's findings.
> 
> So for v5 my plan is: __xfrm_policy_unlink itself advances the
> generation when it unlinks an output policy, as only output policies
> decide which routes get cached. The IPv4 bump is a plain atomic
> increment, so it stays inline, and the IPv6 one always goes through the
> work item, which can be queued under the policy lock and from the timer.
> Insert does the same for the policy it links. The callers in process
> context then flush the work after dropping the lock, so that IPv6 routes
> are still invalidated by the time they return.
> 
> Nicolas, with that, there is nothing left for a caller to choose, so I'd
> rather not add the bool. A caller that forgets to flush the work only
> delays the invalidation until the work runs, as for the timer, instead
> of losing it. I'll state this in the __xfrm_policy_unlink's kdoc.
That seems good to me.

Thanks,
Nicolas
