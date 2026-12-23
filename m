Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985571;
	b=HnzY3sCbPq/dUQvJRs7z9pwpOq7oZvFwQ2HGxbCwbb+xevPuizdKqYxwnTCmKAkEOB6m
	 SFDdRxFD81FSvH1rSkxryWpXgt8n31OpieQRZ4fFn6cSdX7css3NwXt8ecWzie4myV9V2
	 v52CZ9z/+2Kn+q56fnIqqI7AwcKJV1nODPZmMJkXHqqAz+UeCksmVqLHaCIBCwjSTCTJ3
	 mCtkpMRxthHpHyQMpQIVtmbSP+OwycI4u0Ogx3HlRosMNv9vKlgPwfAvVs46LhR9NT5WR
	 Cr3vzCc+Vj7L7mnR91VJZ5QRdRz3raQPHF5O8RCMjpHqx54FTW3PW/4LameLFtuQMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
	b=YlI9SIZWEicKQ9w1+SlMjFRE44kMH7UAamXJ5J1nTHEesVJ9XSfqJZ70duRuMNmCp2tG
	 CReqtWkzWABSdZ1ltkC5wJUqNbc8Wlb04rMR2F5dQxEq+HTPlo3Hg++E4eX4UAO/LgZmx
	 pWE9x6xcfBKv4zH1xTm5kYr1/Tt0w9hfhFBRDvyJA7IZDgmmRntxQ+hSQmvAhSUgw7kO2
	 w86242CGmIo2+irqCayceNLPNbWewGVqMBNuKUYDAoinUHW9BEdp6vANJDD7SBFqhOK7y
	 MuvJbmSjHt5VYuScXYvKB995D7lv+GamQQs9W0aJBmmxjghw/vEqMHJC6xuGN93sphw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1ufotwy;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD17606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 00:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1ufotwy
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a0b1c35eso543878d50.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985570; x=1798590370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
        b=D1ufotwym3U/caoj/0x03aVc19x6icMbGf0TTZBxtwk+Af1tjMOzwQQ5jkTLuFn/Gq
         wsDG2esmN2nhmPqMOmEFx+D/YXYidNTG7mbejPMwLWBHTo/BS9URk/P9fS9aPbFtx+4B
         z/pCeQUFAwMyjnAESVZgtd/u98yMK/2QsayqkiWNkr+KOqaZEa9svRlCdj5Mf87SEw1m
         LW/lvUSPhV6xIhmBtpPdJCRRyANr++geEjukf1ssILJLCi2VSVm6RKTb6aEOjXnYnbQD
         yMP5+rQH9b6+M5M68nqqogpdboB3owAAoUrmDQZFseLQ21fALaoS7euxyNq3nD74i9cy
         5bRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985570; x=1798590370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
        b=tGcFDNhOxAxhnFfsWXCE/07vakp9X9oHraeOQJEs7gjbBV5WxYUnKC93YVHuvHOYU4
         qmBlMF2MbsXdE1/EfuvGFdmnFOOjzxklzVWSfCcat05q9tne1d8qIaxgxXYE99FWLeoO
         E94+cJqXMHx4iSKkHncF6kjcx/4Ok4ckvNoXTh2Hp2CqMwP8d6US1+9gwgl1HWTwskGO
         q+5KSHpspco2mnG3KnDPhBQaqql1lF4Iq8826CUQ3cDDanRUD8qisvqZBuITMVsDHMTK
         I2mcuiSTYUkLeulXH+XGH5Iv1hIG5eqc37Czl+kJwHFfvpElNfjV43nHflHctl1T1w4q
         CnWw==
X-Forwarded-Encrypted: i=1; AL+hErG3RLKnqz9C89OniBVh9/BPi/riE5ZAhywJ6+VW5exAEQQsUFSsMj3Tac2yk5SM6ojwyrNazl/hdpVT2M/IO9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1tdJplm38Ic4VRw0MpMXQPIayJDi8lXNvtP+P6rQRc0Fv9XAL
	IuUmkEeGwIDxV8a4+qNf1x+KJmG7SASwXKPWDHr7gvCxEX5GE8aTiIDK5qqvuFMUIw==
X-Gm-Gg: AZFdTZdpxNzpzjrzUbJwCmfo451fcQn71GohY6OqFF1v4H3trwJUCIb8Rzdg+YGdpxr
	3rQJyNmuE7zKDzPRjVer4MdcSq7dO9T33UHI0jfXRA5erGzoupegI/CKL3iZ+6EATj+HNetYaL0
	P1UHGFRK7hNVKZNkjVAfqg5fFmcMCu6KnRbDfCqI35zw2NmnZoKO+HKZpI9BlJYnKXzp2n405Dn
	xR0vRxx0F6ExG78IrcNyxwSXDUd5gVKEiQChVSwAyzS+oHD1XYnLZvwGrF1sINJhdZV92lBl2KR
	9pcWp/DFVCDlLrjOws8m3OQXnMns8Iittg1WH5Ks/J6sPANP5VvdKASF9OXtE95ZEfGiiXldhDS
	++atiYMaTlgFw2kqFNlgOCzu+H4p+P0E/bKW1MevuJ5rUuAZ1eLpG8eM+d/yFWybM5uOUaznacg
	UYQz6KpXIxEDxyRPumxww86w9xp1p5ufbrDcHv+AJgFzECZF8bpas9OoJeDChFiiTDSVrcBLc4W
	adHSvbVF8bn0J61jFsFAh4LFD3cZgm3lIaSRJ0x4UrKj2EsZL7EYMBdHbLrAgvjyMrvpRdF/iuV
	/QFX7GEJPNYOU+gv4fRKDrUcSwZAVogNi/NgUlIKftmjnFDTvxGS21gGHVKkhMK+oM2jhoEeCyf
	aKZv3fvhu6OMr1neysw==
X-Received: by 2002:a05:690c:800e:20b0:8b5:7f53:4beb with SMTP id 00721157ae682-8b91931426cmr8515477b3.34.1797985570461;
        Tue, 22 Dec 2026 16:26:10 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eb2838sm55297667b3.23.2026.12.22.16.26.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:26:09 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Tue, 22 Dec 2026 16:26:07 -0800
Message-ID: <20261223002607.99164-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220220459.111681-1-sj@kernel.org>
References: <20261220193713.65239-1-ravis.opensrc@gmail.com> <20261220220459.111681-1-sj@kernel.org>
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

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

> From the next time, please don't bump version number based on something that
> not posted.  Also don't mention unposted things at all.
>
> From the next time, please do following, too.
>
> - Post a new version as a new thread, instead of a reply to the previous
>   version thread.
> - Add full changelog for whole versions.

Thanks, SJ. Sorry for the versioning and threading mistakes. I'll
follow the posting process you outlined and verify both patches on
mm-new before reposting.

Best,
Ravi
