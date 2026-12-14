Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234506;
	b=vRYRVjxnTmg4Yg3WZfni/VG4UBSbahB2nzRy00nPnfx47wTxVSNI2OVZc8m7EXS7jjCU
	 WgOmeFJLEdMKDqX3g5zt2VjLeoF1EKAP+FY1OgIQP3hJ7ToWbj4sX6RQdTf4RIDjuROfN
	 KM7XtXWIWIV6eOaoB0srOXIgHcbP/wUWSBh5zH4873KAgWt4fz660wBr5w/s2fmWMfe9s
	 TomrhOLHtOItWf25wpusgkLRc1YkDhURg6H+GtCwDx6Ek5RafWM8BN+N5frSIUDE7/JgL
	 rrv5tGX5PKoyRQJFU88PB3bJSavi1omrqkDFTIX0mfZErHeYNEiEagz9fNG8f4/epUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
	b=lm8Sf4qerfU0nZCEoylyme4VtM08n/WBocxttxjn0E9aHzHq3gSvLIY7lzhGkGqg3tl0
	 rdvpn0YWX+PJ3A3u7BbsV7t7U1KE+p/BIFXSb1TpKRQtVKghKs3/ytVbrz5yWSx9VIGbk
	 rNbwSYywxJTGCaKj6ThTNVIh4BUbKVxFAkGyhs7Qtwrj3/6enrVxfgy36yNf6OoZP1QiB
	 HTKyA+eBqczXH1biVOnu+WyVcY4uBLaUOyIuVdnbTsc2EznV9SN5xep4NfMX6B/nRoXzk
	 Q6aDku7lYbvWujVzAoBHfx9rWGqIBzZ/ejd3M4KifAjB6lPTN31bnEQcxrZWcQQ79RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AE6606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 07:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AE6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921e822b7f1so37531966d6.3
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 23:48:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234505; cv=none;
        d=google.com; s=arc-20260327;
        b=aFUi80NFrRruf0GKSS8KUPwnaajjxdR7hR8RilfYYnrfKr5au/yrbCDp1C3ZXAoVSm
         dSx+wK9+kxGpxAdxLPLBXVNJ+3wUfLGhZMMFntd2K9P936meb6ZmdMl3fDZP6NbVKZMa
         ZtelUX7k+9KzCaHPizM+5gus41sTfFS6qG091LP2BDw6GfWzRG8TAuNf34ZlDGcLPl1t
         x1px+GWYU4NbqDzvpFU3yydLYqadNBe7kqLILYZAAo9KQUzA9cer3Rg8KY4hxgWYXbdj
         q6il1ZmLNG5L3AnOZ7F3DkU5m7cauACllhonRuLWHiiXV9xiu9cN6xvv1rJtQOFf1XDs
         Ai6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        fh=Q+Ths+TFCIlK43yvnYTgxRirAkkVlhLOQwKbHktVTTI=;
        b=rVwBofusGrH6ZVTyQHxRrlMI1oJyEMqR42tuz8vqUo9jPnlgB3e/2+7nlcEA5kgTsu
         gBIprUnxvHoGo9he1F8tJjjzzbkdPJ5gdmfYFkQMq94vs/3NafstswnscmP1u9GrhjbJ
         uG7Hg34Gw4Y1BGMrEVzULsfqCgenDkvSOsEFu9xXi6pd0RFHzN5RTydPbpGu+yjltwKD
         arbX6garBaMKhyS+pdXFoTYBgpFO1GFvDYOV8xDoxTJFgTuVwt1R3mYc/3MaavXtLYlq
         Byc4yWpqnIrxhP6zHwLokNDYGa9297tHm/EWemlgt3bInwJb57BUq+mIxwj2toLAdGUW
         G1/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234505; x=1797839305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=sweB05LUoHMcI8bzcGw5r7Zj6dhRS1W1oV9oHhP+p/DtzR8psEfpCHkQlRN+vPOLix
         taE1YclGEG6b79r816IyZUWRnUGpMecyUHoeyB5EB/AbHU6qS+YFOpQ1OzXi9gvXiG5Y
         AGLEvZmn5HokHwdF336JZ0ol3ey6ubYIy2RADCFwXt51dk9QQbI1RkCskoBQSSS0Dxp4
         Y5sev5JZjUveUzf+UK19YVicWv22DqdRr+6aHXzd68X46Dz7SKe+PnzkNwTUPXPoswHJ
         hyJTJUMP8Bn+JM04yxBvZAqhCqFTtPWGiNn/KXqyjaKm10w9+JzJiYph6634WidoWyZb
         tgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234505; x=1797839305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=k1kVqs305zdIWnQIsmzq3QQwkc6eAWh9CS9wLJ+R6Z9xDIR392WvQ34YSNWEAiS6Q2
         M7gFnYFyLn8jNWod4a7G8QZPJQb9LH1dkep2eBXEa8a0/uefChoF1yGumnWuYncqMpdD
         OW8A9JZbpRcT+ZrtKR3QanEDbZyALC81fgIOs4b07nLQc1xb94z3m+5rO0o4lO0pNPNa
         o8z6pgEDktERqJXEgumxrqQljbEp4bGU51rqwbvcFopCwdNtgT1HQm1+SBcGh8lhL1aM
         h1R6WoVlSD6zwamoLzEl13rKf+7eod3Ks4qlo7WL4f6QrNj2D2q6kE/6lrFeSNIAtKg+
         C3cw==
X-Forwarded-Encrypted: i=1; AL+hErGJRevULvh1AfFJ/2ra9UBSBWbBkbpizF3wUGWoURzQzmOXNItNdVtVIClECd7UtfqJ9902Z3YJz/91zAW57Z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHug4uaIYwWOV8HtaDjftuA//6M6IF+N68IXxbv4gYBbyVZCqjT
	EdMmbOjTqmTYhwsDIjegc5dV20ccD+rtfccRwpSLd7OmJZI7lvkjKU0ufDAIzSyuN9Szr1lsTgn
	pfTk7pwDlHvbDbyjMYpfNVfsPW5ILHvg=
X-Gm-Gg: AZFdTZfUc2iqtbmqNuw12mPyNO3ZRDD/jjTy23tGsy9Z09586vR9xMCN5azOJ4Pk2Im
	D12dWbAtPFX/QqEoXfNk9Z/xJA1Ndk3AKYhi1qwGqNWHG5GV8LcjQnpEZs21caUCsOlbaR/MEWn
	i5ktRwThmrIgWTteXAhlZ7WqOlxtDOF+XAiZgqd3NH7tsWcKRhctFRKL0an1n7tMnCe9bJ1dzrC
	AvK+XjeN4R6ZQG4GGs0wYYU0g4z8m5t/9asFolqedBUnkbnLlwwcDRSZSK6NuWEL20HPLNFFwT4
	NP8aRwqDhntngpDJ2uFmP0QJ9TKBi2eQEHk6Xz9slSmdyO/0nIWqCOMk28el56TB+TE67m34TZm
	MOpE+lnbC12wy2Lc/d7rdRTdlOmdd9/FweHFCPlgweODpUlwk/BZcD0Ptaw==
X-Received: by 2002:ad4:4eaf:0:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923f5d15c94mr112988006d6.6.1797234504725; Sun, 13 Dec 2026
 23:48:24 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210123421.2340826-1-zxyan0222@gmail.com> <20261213112220.533100-1-cyyzero16@gmail.com>
In-Reply-To: <20261213112220.533100-1-cyyzero16@gmail.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Mon, 14 Dec 2026 15:48:14 +0800
X-Gm-Features: Aa3M54oguiG3gEeJhs-cQ7zrWpd0tmsPrkFK7Zq7ejWoCMarnyeSNIq29k4325U
Message-ID: <CAP7veTJmm+sB-K1FMiUmmNgK3jea4oVFg6qHE_rs7qFiTDfxOA@mail.gmail.com>
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch, chenhuacai@kernel.org, 
	corbet@lwn.net, davem@davemloft.net, edumazet@kernel.org, jstultz@google.com, 
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com, mlichvar@redhat.com, 
	mohd.anwar@oss.qualcomm.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	rdunlap@infradead.org, richardcochran@gmail.com, rmk+kernel@armlinux.org.uk, 
	sboyd@kernel.org, skhan@linuxfoundation.org, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Yiyang,

Thanks for the detailed and very helpful feedback.

> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter.

You are absolutely right.  The mmap scheme interpolates assuming the
PHC and the system counter advance at the same rate, which is not
true.

> Whether the existing auxiliary POSIX clock infrastructure in
> mainline could be a good fit for this use case.

I agree it is the right approach.  It reuses the existing timekeeping
and clock_adjtime() infrastructure, phc2sys can steer it to the PHC
with both phase and frequency correction (no discontinuity), and
applications read it via vDSO with no syscall.  I verified this on an
arm64 board: CLOCK_AUX0 reads at ~44 ns via vDSO, and clock_adjtime()
with ADJ_FREQUENCY / ADJ_OFFSET / ADJ_SETOFFSET all work.

So the shared-memory mmap ABI proposed in this RFC is not needed and
I will not pursue it further.

Thanks again for pointing me in the right direction.

Regards,
Zxyan

On Sun, Dec 13, 2026 at 7:22=E2=80=AFPM Yiyang Chen <cyyzero16@gmail.com> w=
rote:
>
> Hi Zxyan,
>
> Interestingly, I have been exploring a very similar approach at
> work and ended up implementing a shared-memory-based solution
> for fast PHC reads.
>
> > - Is the fixed 10 ms default refresh period sensible, or should it be
> >   derived from the PHC/counter drift?
>
> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter. While periodically
> refreshing the base timestamp helps limit the extrapolation error,
> it does not compensate for the frequency offset itself.
>
> This may introduce time discontinuities when the base timestamp
> is refreshed, resulting in either forward or backward jumps even
> when the PHC itself advances continuously.
>
> Similar to the current proposal, my implementation does not
> compensate for the relative frequency offset either, as the small
> discontinuities introduced by each refresh are acceptable for our
> internal use case. However, for a general-purpose interface in the
> Linux kernel, I think this is an issue that needs to be addressed.
>
> I suspect that addressing this properly would require some form of
> frequency estimation and clock discipline, which might introduce
> considerable complexity if implemented in the kernel.
>
> This made me wonder whether the existing auxiliary POSIX clock
> infrastructure in mainline could be a good fit for this use case.
>
> Auxiliary clocks provide independently adjustable software clocks
> with vDSO support for fast userspace reads. With the auxiliary clock
> support in phc2sys, an auxiliary clock could be synchronized to the
> PHC through both phase and frequency adjustments, while applications
> could read the synchronized clock without a syscall.
>
> It seems that this approach could achieve similar goals by reusing
> the existing timekeeping and clock synchronization infrastructure.
>
> Thanks,
> Yiyang
