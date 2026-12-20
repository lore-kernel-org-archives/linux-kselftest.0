Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725402;
	b=XbDg5fBgCxm2jPceEYeW5Nk0OxphlFQZi303KMJg1LfuPZRp6RdQy11EOHqOU6TVgBM2
	 eLpx8mdbpBbSnt4ZRDpsaw1VRlyMr915biVvLbxwEp/U+NTUeF95AQDCwYmqPh2WIvpZE
	 GHGltYSf1bzJX5BcfsBH+KNSqJA07uHyq4K4jI+jgaPYK3b3dMutwXDqCRZNyHXIxtF2h
	 77z+jY4iBSG9qtPlBAdQkCIdDOTipXEGRyQW+Bz7x2hN/9vx3Sa/ywRVWyoXZTMEM2Kix
	 MTPP7EfTxUBpTqgiaN9Cfthnthl8mAqD4q5ukEEtHAjuNsW82MYcLL4GAbIthVpAIPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725402;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GyTUuB6URSR6QiWO4bT6Ulx5oOPIZLELgByAVQvlwEk=;
	b=gWjvFBnN3VUoe7IKQzreTl3WuvvQ1DFp5uX5bJwcDXo5udk4ZQCmyXp1QhkmX7+b9XCF
	 i82m9Ay/sgxAOihHn339OGyWLK6BHHzEscfZ90ib6RYD4eAKHUq2+DAo0jxgVy/ydytPL
	 sVdcjBZMe+NJAR+V4Uzdkvkw6Scik5V9cwLX6EeZF1C1yCSqlSkg8+vXIqjRHcPmZVxz5
	 LmxIshGwxyn2onGFkcU6npHS65TaeMXnkjqWpm1gsxuW7+qn9xdhyjDlwpNOXLCwZMnbs
	 KEH9dcWHG/5MuB0oOZ8coWQTnmnSz9apEnrnTgVfWOkXgT4htjogcswYI2SfuIZMEwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=k5zxdlLC;
	arc=none smtp.remote-ip=212.27.42.2
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B57606A32F;
	Sun, 20 Dec 2026 00:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B57606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=k5zxdlLC
Received: from L30177.local (unknown [IPv6:2a01:e0a:ac2:22b0:cd7:bd76:3844:8773])
	(Authenticated sender: vjardin@free.fr)
	by smtp2-g21.free.fr (Postfix) with ESMTPSA id D5F2E2003C3;
	Sun, 20 Dec 2026 01:09:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797725393;
	bh=Trw/J67pFYCshR/T0HRAPMevZdTEJw/N2rZx/In2RYA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=k5zxdlLCYjgghzo2xaZ2HAJi0EuG7R7G5giqdrPqRZFFDTki3UVZdMuXVcalcKOTH
	 haL3uWzRRF8jzlrf7DkwjXd3VjKf9a9cw45nK/fyNcmxoEqcHGuAMSbk9yMYEK7r/V
	 puqwUGI9RepffnbGLNMVQA2vWwW1ZqJIqHUYrla8xPbV0P/rA2XAWQ77+LKTd6ZXKW
	 L2k+Mo/ajy3KOL6QltWNiOt6Av3aMEtT9b5Z9eoCtvyqG7m6si2Vf+nQZhFYhl5GLc
	 RjhUxBQ0bsahje1x45b3eDjymT8bGCTEUzjwNzzQmoSb+/VCsAff1AKH9F16tgauVh
	 vpVu8r5NmNGHg==
Date: Sun, 20 Dec 2026 01:09:32 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	=?utf-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <ayccvAE0a1XrSQ_a@L30177.local>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
 <20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
 <20261219151215.0591f141@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219151215.0591f141@kernel.org>

On Sat, 19 Dec 2026 15:12:15 -0800, Jakub Kicinski wrote:
> It'd be great to get a review here from someone with routing know-how.
> Perhaps FRR people since you mentioned FRR in the cover letter?
>
> Is there interest in deploying LISP on Linux?

I am one of the FRRouting maintainers. I prepare the LISP support:
a lispd daemon will handle the related kernel LISP nexthop.
Before I emit a pull request on FRR, I want the kernel side to be
solid 

Of course, I do not merge my own FRR code, I will ask other FRR
maintainers for their reviews.

>> +	if (!poll_state_synchronize_rcu(lisp->rcu_state))
>> +		synchronize_net();
>
> You(r LLM) seem to be using advance RCU APIs for no good reason.
> Please don't over-engineer (or explain why you need this and no other
> tunnel does).

I added it in v2 to react to Sashiko's review of v1
  https://lore.kernel.org/r/179581834896.3135.15923750690737278293@kernel.org

Checking vxlan and geneve: I understand that they do not wait. A packet
received during a down or an up is handled as if it came just before or
just after it.

I rework it tomorrow.

thank you,
  Vincent
