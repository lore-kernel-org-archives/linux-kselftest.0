Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515401;
	b=M8xcKgWNbNG2PGni19opKJpgA94zdO2ZbV1uXwUJr3KpQ/LoRvf2+pLbDSVee7pg2ptd
	 uqjGjU1hUYjvPeX+r/7cUXS6NVZz+W6MEZbA/Cbltc/Fe4krjwsbd1wz7exIOaeyVHq3G
	 4m14CAinaaLTbo4O9CQunx6szGzSCsLqywiimeEA2oEkg3azH4nROLFr+rvTlU/B1k3lo
	 1doRlrN68hzd5nJNiyT0imtmegz4DF2ym2GeWrEwd9KbDDBRJRwp+YzLNvWFwY0MVIGFO
	 Fny69GWC05RJDGOWA8J8tbYOy2Z/4AM9sOvEKqL0j5DSoN1cihgcWomqNKGiYX5VXbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
	b=XvzM7Z9kx73bpXM+uR7/JynCB8sqlW5nL8cDcWCgzbW7Oai/S0KllkgrMEWdy5r+vH8S
	 YLRMxv+/f+06M3DWCHhWT5jrQyUTFPwBcGeGRP8xULxq8ZH6qncj1NijwDrNiZ6+EGs0J
	 VckEwna/+4fxTyKjJjc+UYNykd3W3sSQAHY0g39/F7+utX5S1UQ6HCRoGXpRiuy4fiJp1
	 tlcE7de2LPtAGT/OsCfQjC5SdiNtZ2fJKbfzLhm9IcaMxAiPh4OR3jmaoVNVLZMsYAJvK
	 WX32wl8oB5kNc8r/VYm6e9e1KKrLkWoLvfz7Eq/dH7/YOmAhmohwe6y9EwI3Dfz8D/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO5dXsOP;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD26606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 03:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO5dXsOP
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so1746885a91.1
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 19:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515401; x=1799120201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=OO5dXsOPMPoA/IO7Z+/1dZ+KGxddFOtmVLuDBjnKMMupJs8yNQWYSGyEiPB4PEW8VU
         I7PLAobPQY7S4GW43Wo7V8ssBnNy1kUgUfAroB8nw/n2cQ+hJuki+5uo3NDGGtpHGU97
         2BmqaB92FAzWzL9dilsOf7Zb4+76m3fuhSVmcmdaF9i2nHsk1nDgAW0j2rI9Atnlb2fz
         SuaQfWOVm6pfU9uhGIU13Vl6aZF1ddWikE8ONWumsu0ynD40goS9dXmtQ9ACFuPTZR3I
         LyMpGlmWRTVYcUtkKE4R7izE5tEvF+XgVL2W+WeFNuGjvwiafhY+j4JRKhcp4ZWIzXr/
         3/qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515401; x=1799120201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=tUqfexS77rUvcfUV0gVtSduFZd21ToTRrOgWXmM25RQruED7dvstSMSOJWnoGau+s7
         uVaFXaC16eay5AqoQ8xKmVb4/+aqFLhmheNLhskMlLagTDwon+F32Pf2aoTyncj315fz
         IrI1H+dYMGGtQs1ezi3Q1W7jqA1IQdnZtEf12djcjPPRVJrCsMb3y4+BDf5YwQRU+h4y
         +mJ10dNYKFm72Hd0gqT8HymwdhaDFttjxyVA5tkmyPChckaZxNoxzHdzCgA1Ay7S92+5
         CDLT5dLsCjeIkT4TagF9G0uKcBEKNT260clmEJ6IGAvVqrpTYJcoU62fSTzYiesXMhkh
         /nMg==
X-Forwarded-Encrypted: i=1; AL+hErE45ChJcE1XuRjECeda/RWBFfkjemYJQEPfe4pIxBwcSdf1fYO93L0d0SC3h2qBEcvGJjbpc4Mhps1s+vNiATI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9kGJghx5FcJ5tOAA/Bv1soCf2ifLwlWDdbpFkWtBnRy6IsR1h
	MUMvz3ymuXVlCBv3oSXrOaNKmgeboVpmrhglOWkwLspvKydNMlHUr2Al
X-Gm-Gg: AZFdTZd89fncF96pqkXFLZcx+nwdtEeogluYIJad9D2cADML406qoRwb8OunPGGGHxg
	6SITlnfSpmNJ+WqKBYRBYSpFwdgKRmvV0XEmxD+iOPspwzuUBGpr/ynLtxtBIfpOTp6RGpGMqlo
	NgtjW9d49dveHMpmbgeRJbm8nVcCTfbQCznqU42AGPSp23tJB4uU5IgWCv3OU4h1koI2NLjq8xz
	c6Y+xFJfvYHgHiJ1xXkLQSj/fzT1mYnfnJkFHgSVu3Bv2t4t9i8NQsjQNBJnng5rW397t1q5W1F
	2lEBIqPbzBtY238y8fwKQxlD0MouPA0vOHzMmDC+4ObhALPf4aSa+dopUhSv0TEpOHGs2VNNG+a
	ZSa5Cqgvv6jFwtPNdknXRS+xCHQJXtIOJ2UonRcsGieq0LxrSkBD21fMEwarzhIiUhRgke0/WaE
	rERdE03HIISD4TTe7ftLJpbjlNN0ch/bV75K3PqtIHiX7d2z9pxMhCRJWeprWdKXY3HcLeb89ok
	m8qk6ABW1ABgw9e+EBveBqkNdg04kya7mzOMqNvs3YplO6pADzVC+ArQ2VcRdnUCV3BTkU9TObr
	YIyZWdhyov4MRuklAHEJQoZSwvVSo97q3q9HQc0LoKIqrA3fniJIjbZj/feXVQo=
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr14123230a91.51.1798515400629;
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm1312751a91.7.2026.12.28.19.36.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: daejun7.park@samsung.com,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Joanne Koong <joannelkoong@gmail.com>,
	=?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
	Hao Jia <jiahao.kernel@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
Date: Tue, 29 Dec 2026 12:36:33 +0900
Message-ID: <20261229033633.1515190-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com> <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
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

On Wed, Dec 23, 2026 at 09:34:11AM -0800, Yosry Ahmed wrote:
> What if shrink_memcg() just returned the number of freed entries? We
> can compare that to the number of pages in the folio to that, and only
> proceed if shrink_memcg() >= nr_pages. This should be much cheaper
> than checking the limit again. WDYT?

Thanks, that is simpler. v2 will do that. It avoids the second flush,
and single pages behave as they do today.

I had measured the same rule on this base before v1. With a limit of 16M
and pages that all compress about the same, the peaks match v1: 17.1M
for 2M folios and 16.1M for 128K folios.

> It is possible that the written back pages were more compressible than
> the incoming folio, but that was also the case with order-0 folios
> before. We can revisit if large folios exacerbate that problem. We can
> also try to shrink more than what shrink_memcg() does by default, but
> that would add synchronous work to this path which I am also skeptical
> about. So let's just do the simple thing for now.

Large folios do make that worse, mainly at 128K. With one node, one call
writes back at most 32 entries, which is what a 128K folio adds. So
storing one never lowers the number of entries, and usage grows when the
new pages compress worse.

I swapped out 2G with a limit of 16M. The first 1G has 128 random bytes
per page, the second 1G is all random. Peak usage, where "entry count"
is your suggestion:

                 base   entry count      v1
  128K folios    379M          379M   16.1M
  64K folios     190M          189M   16.1M
  4K pages      16.0M         16.0M   16.0M

The 64K case comes back to the limit. The 128K case is still at 379M at
the end. Usage also stays high after the limit is lowered from 256M to
64M, even when all pages compress about the same. After another 1G of
reclaim with 128K folios it is still 256M, as on base, while v1 brings
it down to 64M.

These are single runs of synthetic tests. I will do the simple thing in
v2 as you suggest and mention both cases there.

Best regards,
Daejun
