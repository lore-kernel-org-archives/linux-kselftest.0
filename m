Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864101;
	b=eF6OrtgItre2OTY+XFiafpuDGlmklPwP92KF3jdjRu93Dk5zoMjm8OrBtJ5bqQvfI3MT
	 EhRx1ir8KEjrRXOABPRNYVp4rTbd7DRrmngIGW+naw33LQWBm2NgtkUYB36uhG76XYWMG
	 Prrrcmoghq+sHPahjmMZaWNwcOMDu1eRI/27WZbyX5YtRQKxIQ8QZPMYkI5/xUwvmZCx+
	 fJj1TcwOJClyWcMU9tomQiXZ9aVv/p+uMWyCIcHxsozlYyCdZXZ4957z4W7z2GF36zNcl
	 j5qGpD5mmhDLgbzfu4pC7r/dTS7f01bmZmZieWwcI0AOsqmjIjwd7OLPzSb+T0TwOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
	b=q/uC0sTgIO1CHRtJiGgpaRdSxFgAuCIKJlS7mu8r96dKbaMNikdditsNCnz1MbRuATiZ
	 nvGCNfp+ZtDlAjo0Kz+vw/lBVWJdbus6Vj+ZEUskSdLXUrQyfhVW32yGfCWf+uP2I5HXZ
	 mFrxw9GFNKWT3AXJdpyi9/EC7uZUcFTDpNRwX6BBUvNBU2/SYuzAY6Lj5Hc1z2JBIsDAF
	 WAsPQP3gO6PwMkDgs25M0otpPftI2DUNBc9cPi6AF/5Tv2Hh4+LP2rC9utTLYuaYPkSUh
	 jQtnRTBtBfJSZ2p4Tx5F7eKUIoNHxNJ018P7pm73nKhNxZhUpwo1wwC2o/t6MCtfuWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cedxlAFP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF0B606A334
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 14:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF0B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cedxlAFP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso40824635e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 06:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864099; x=1798468899; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
        b=cedxlAFPiRXOA7iLuMVYuc2tUVkwnSpJY88QLNHnU3L8z7c13emhjyydU86fF+jlAJ
         yaU8thOljHgdXA9ku+RCJC/MCP1GUQfNG3jirqmVqRpEhctYDaS0UTP3sFH5rlFsjQJO
         SAy7LruiFXNydeHZkQhaTXqQ7RcmuWK0lt+nCP5MCIjcP5u3ZCdsZB4SsvD8opwOHYpl
         mS3ctqsLuhvwveZqxTa3fscwr4U48sfGGMqUDoaA3PCbdo8lmE3KO4Tde6A0+V+kdPJ7
         ff5fsA8BoTSVj/3Rc9hyXGF1oysuOgY70jWu3orl9F0qJegni5LCVJjdj9qrdcrqx+0l
         6i/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864099; x=1798468899;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
        b=wWItmJrfHlk4EjecobD1E+OX9EsQ+IIlxKxO7/ZaV2nQJmtmOZ/c0q6H/fgygP8kEm
         O+OWNdijrDy8ZDKqINDFKDXlyBmRImLN+uLywLtU2HeUazstA0oRPEiyDeViDasUd7oz
         5XGBN9wCIELz0LNdk40sdWuPF4tp8jFrka6O3joTbLTuKONoI42FB/rWYZnHdIYtN7RF
         B8sUoLu2B7pn96Jb0SVYkNELbUXSVStcfnqqE/XkOKftW21PxwQko9daboC0Fn+95fZz
         qgx+3o1p9NshvzwdiuMb4E95wMfoIymFeOTCge5IlDuGCdBUPREnCfY/EuxtYKM3BopZ
         FOrA==
X-Forwarded-Encrypted: i=1; AL+hErHJ1SCfgqAaeK28yCgLVkDjm3/lWqe2W1T4O9WPl2SUJ+ooRmL00CF8Ib66LaNAtxnHZE5UW5oVJf+JxmZSV0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEevQ1V/HJgXYtEc4ltb9r94qLiDFkPI9L/fPssPoVLkGFSvt7
	2D4Gf1GGGlFxgSA8zbj1E3T+DMNGMtARP3Hx7iVzl9zdj7l4dHq08pzl
X-Gm-Gg: AZFdTZcc+dQLXtWhWA45PPOGA1RJ97M/D0IGuXpFYAuDISBKK6v1uKDya4AuEa7+TGk
	8CSlUoWXQPeV39YFdeuiackHOFY5S3IBVLviVJEpW0b2rYYbOMaO8biZ0vAVxlp6I1afFTcTGpQ
	0bHYhawygNLEFGrKbMpUKPGoxpx1r2eCOK532ukEYTBzNG+FBR/1WNqGsJZ4YGePp2b25022Arb
	9zCr4NsLEYTigYwFDcKpyDhiODZ3E7BkHWpNpdOKdMaV048CG2odwgxUk6CQEzUFlGrImQ4Oyab
	sfSkvh5gUelpAuu2WMxbI90uk2ETw2N0GxDawZhSf+aZF4LLC1U8LmN3XvRAINPLsyn7kDO4xy4
	v90OPyKkIk9PDY+8iSlxsMM1Mz067wcx7vAq4D1OuhEWa1Z0IrT31UdkOXygzeWbKrHZjkGFgch
	FHHu/SLou0yo0+IpjBSy4X0grvKSxYXb3L1po/1hsZZljLzN+Kal9Fo4vx/zUAEa2lFCatOHKjZ
	o4BV4Q3gB8NTWWkOP/APnqdHb/HCufxDsn6jh8yKADCilHH08UAlMXu6KiKRnXk6ffCm/z/GSD1
	+2QMoUjOriA2fHLIRNAgnJXdqyUenfzMsyLTCKPwBxagq5FOoURtdw9gQrslByFLzw7MgwdmZn0
	=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr107646085e9.7.1797864099118;
        Mon, 21 Dec 2026 06:41:39 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm167936985e9.12.2026.12.21.06.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:41:38 -0800 (PST)
Date: Mon, 21 Dec 2026 15:41:22 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 12/27] selftests/landlock: Assert
 audit_count_records() before using its result
Message-ID: <20261221.8018a8a25339@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-12-c52f23f7ce33@gmail.com>
 <20261204.Eem7IuNg8Tha@digikod.net>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.Eem7IuNg8Tha@digikod.net>

On Fri, Dec 04, 2026 at 06:07:44PM +0100, Mickaël Salaün wrote:
> In audit_exec.signal_and_open, the helper is still waiting on a pipe
> when we count the records. If the count fails, can we skip checking the
> counts but still close the pipes and wait for the helper?

Good point; I'll change these places to:

  err = audit_count_records(...);
  EXPECT_EQ(0, err);
  if (!err) {
      /* use the results of audit_count_records() */
  }


> It shouldn't
> inherit the audit socket across exec either.

Adding that one as a separate commit to keep it separated.

–Günther
