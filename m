Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796078402;
	b=1J3+NHCHgBPyy6jsExTB5+G14Lp+KqBBLz+B9438rwQ+XC6MWLU/BjnXnFVkxtHK42Zq
	 KFTroUMKsLgcc4bf5uT87jeQoqnnQj6RbZSfazyUIAWymE+64C2HRz6gMSFD+eJ0w3wt6
	 TWHZyqTIt4U4YyU0hlW9W2nUw9rilJXfgvdcxIBtOzkYk1QS3McMBT02u+5EOhvrB2txD
	 6RJTBp5oUOBymCKq/hZTbnMlhfD+r3seZVDFxZZzctLCGBs4nhzdxPErFxwV8+JWpEPZr
	 FJQfc+v+4joY+Yk/IEOh1ydzAc5KaBGYVcZZ8++dfCrignM6YvA5iZ9DCmt3yYDgScA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
	b=P+nFFVyZIyIpMWawLAEINLAu7xrt4oHdR4SSb4EoxO3Ocbyye/jzR5IcppIrJ7WR39Ck
	 lQdUY0f8Qg70ylRLxL28El15QYdRIpOK/m6UoeHzqFqTg43HjasqWw33Mh2rrVh/2Rqdg
	 /VaNSUdSKCta+5ynCJIKuYQICNfrmSkfVf2TSDlTmfG5HTZtao/g5HwzX9MtWjPKrEXso
	 L5QXoxEJZchBd0Y2zNKorYRvdsHcLGOEsg9Fz1ZPUOJtBiFZmAmJP1XhOpbnzGd1exn1F
	 MJ2wx0wuqnEIZGn+qg9uK3MVU6gv/fpwtaYqDCU2BnD3Md2MCeHhn1XV7Is1o7QYhEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CJXMC3Sk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21056606A32C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 22:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21056606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CJXMC3Sk
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4770693a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 14:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796078400; cv=none;
        d=google.com; s=arc-20260327;
        b=iDwp6DKTNMYWpcn1zwEi0m/UadL2PiqJCSU0HUnjrNi3S9Jvc0vyGIUE7Z0HK/tYBa
         MyusUk4s2Fnzx80MBeT30i1Km6ZsaMamvY7p+jjHeJHyzzokOPqJuCvgdQHt5FC5BNI8
         5PR8nLJ57lDwvLN64PfGHA9N8SEWseUaHAQCR+yNNuWXa2NyBqnUQCCAJ4Nx9iISUb5S
         E2pVoUyZygdwL8vKwjrQQ1J5jP/lUlteNqAYBPXB0vHnraZaluPkVV2NPfHyid1fEpFi
         cjP55VuYhgQEsgplDn/q2yqA1rpoWI/qbrqCe7cZhF8twPaGZN2kivHkcpMGlH4weFrQ
         74Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        fh=d9gj1KsFKsLwjmp4DqjNY+3vKHM/lon3sWloUUPJAUI=;
        b=liSqZXeu9hl8dQjfj+WmrGQUbioyeqlRDkwmw/p3sGaIV5TObPHB+UtTJLsMyUlm89
         iBaICj89ebpfbtHcZ8OeEO2RDmBSp7o4JdRic3EU8PBvClLjy+vtgCZ/fxdWP3HtEutm
         tZXM2d+vc3JDDk+WMUB+e5yBgrQu4/efp0bkSetpVDMPTyGs4FskTNQi0SCPBZHxPbqz
         NDIrCpZzgSAt+E08Dy/KGSBoNuvotrH+Sdxyh/0p1s+WM8X5B2K0LVI/OEnxNU+o8Zuw
         SMf6M/IacmNV2GAa0WP9zghRaThunWUVLFwAjsgNR058Wn/MHCOcJHm8ALFnDzwzggTv
         H8jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796078400; x=1796683200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        b=CJXMC3Sk4UgUg36YrwXFhDH0ys4MlqRz0omYWAiyYEwS3iITzSdX4ZsMOzSwlw2uej
         UIIVeOnSFmAsXQBAOhTxpWPl6S0Ta+7GZezp0lHBhYdJzenplPA61KWinI59hVcK6Udc
         UsqQ4m+5K+5JiMHE7ZxKYWJOVkI/hwThxNiIpSqmKh+sH8wUB+rWwAqP2bZOeU3DAnaX
         wgQAVQlYvpuDBL5BxcJ/31ZihuFocJrK5WvDRKGlIH1xUbtjsCa5H9dFDodR1N8kbC0c
         Blpbk7BlLPw2jT80XDcOhfvJzKiIdewHHlaKESRPRMC0eUmdmF1uDFdIWRF9j8eyfc8h
         FlrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078400; x=1796683200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        b=2miWNy3ICTQ28Zq3pbjy/uBFiTrn+2Oo8YoRFTomkxEqmuYgvcvby6fUY9q59UHbsC
         FswrOIav9o/D6gPIzM7FzMPswThcLRFZU2390V52cwGfnDWEiTWYgmERKHATpn5xe2oH
         3KB1yALSK/fXrtsTdjVMG6uzBKofvjC6OF2yn5I1IwcAlnQ37zExbNglK8v67SMmF/ff
         oKkSQQIDYYSqJimlf1LXvyJ0BcKZnkMX3qc79Oobt4Fz9cos44tnXEE24/ZlCkHV9hPX
         shZXpI1ygW+8mw6lNRa6RUxL/+dXwhNZi72tP8ypIbsNHz5p8OwygqDJuVdO8oZjESxy
         Zx2Q==
X-Forwarded-Encrypted: i=1; AL+hErEVfABY93PY7teUVOvcB36CReaFYvkBJ2YYsq2KQ91lVx0aEbErLnByUV/rnArURnKnCYW/17teQVtiX1UmcUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yHwSrD3tJ/YnqE8mIH57Ye5QS8MSVgdgxiqmzF3gyEz/JdoIT
	wEP9CUSRVwROdpQFLhvH36qfLK+RV7+5yoy9HxPAbg3eitNre2wbmUEQ9UW3Z736ve0snDEBYcP
	veXgWq7JWS8IUtc8BX8MFIba9GeFB5456Fh1T+hhX
X-Gm-Gg: AZFdTZfyLHo7uUGHfqwyavrdnl5i1gjNui6yH3o3F1hVPGc9vQft28iyOyyzYW0R+bR
	kVhVCR4BPxCny+Zh1cO6Z8/OJvqkWU6ctHebPeCWBWceW3CpfSfGgzVxTJDbl/yHczTzjTLAO71
	0vre/bmy9rePsTL4Gv4p6p2VWvoJaq7/OjM7opvjCB9HEV8Eoc8J2M1JNfYsKiVpgUI9gAURJGO
	QvN7ttgrIWDZjieUKry+Qq6QIuNrb4kHub1UI+fUQ4qNtWJVr8tQUrB4RxDabiu7L9OQnUnRjvz
	fKX904sm0zwXkfvDV6O7mTVXANCP4vJGNSqkTHuAp+vFyGwW8PqQatsOp0TV4XsZQf3zgoxQxDA
	Y03XaYvCBHVdJZy3O3QuPE1TO5A8UVhb4Vr7biqzgJTChGOuy1bPKJBiR2F+3HmyTHnYZ
X-Received: by 2002:a17:90b:3d92:b0:3b0:91ce:672e with SMTP id
 98e67ed59e1d1-3b41c8dc8a3mr31744288a91.17.1796078400438; Mon, 30 Nov 2026
 14:40:00 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1791023194.git.tjdqudcks0424@naver.com> <d7e10b50556ab3b79c7132018249f6f7c608411b.1791023194.git.tjdqudcks0424@naver.com>
 <asLNxHYQ/xQ6KaWy@hallyn.com> <CAHC9VhRMCfahvx89HjSoHfyKR27swLdt2HZuM1enmoi_gxRyRg@mail.gmail.com>
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com>
 <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com> <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
In-Reply-To: <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 17:39:49 -0500
X-Gm-Features: Aa3M54qtfjKnCTUeMRCWDw1_BvJoH7S9UuWxAlJ14an4zksQC_1w4n0F7YmRENY
Message-ID: <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Micah Morton <mortonm@chromium.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:40=E2=80=AFPM Micah Morton <mortonm@chromium.org=
> wrote:
> > I guess it's up to you Micah.  If you want an excuse to get current on
> > merging patches and sending pull requests to Linus this would be a
> > good one.  However, I also understand that it can be a non-trivial
> > amount of work for one patch (which is why I made the offer).
> >
> > Let me know what you would like to do; both options are fine with me.
> > If you need some help on the administrative side, e.g. sending stuff
> > to Linus, let me know and I'll do my best to help you out.  If you
> > would prefer me to include this in the LSM tree, please reply with an
> > ACK tag so I can include that in the merge.
>
> Thank you! Yes, let's include it through the LSM tree this time and if pe=
ople
> continue to poke around the SafeSetID code base and send patches I'll
> resurrect my GitHub SafeSetID repo and start handling the pull requests m=
yself.
>
> Acked-by: Micah Morton <mortonm@chromium.org>

Sounds good.  Are you also okay with the selftest (patch 2/2)?  If so,
can I also add your ACK to that patch?

--=20
paul-moore.com
