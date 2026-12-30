Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646075;
	b=t+3h4UlJH0Iqe+x9Z1S0EHNzMF5W8ljTDQNqyMAgFSkpR8fp2hm/mkDldwbfo4JacVVf
	 5Ut8huWTrHESntZgSqZWTm7cRF2/uOnfBpZwsiLAWImeGeDbSdu3FXwttBGQVUkGKUe9V
	 QS+pWBOG6BydhHSwgJyujSKzmzOUSQy0nMRmH9BKFvM4/3UjzjCbErfSE+cvP80E61Rb7
	 iW1WiiAwQ4SeUYJix4C1Cbj90eotLvXBTcjEdVlrIUqjzN1N0E8YRXhZuq7Lu2DFW5SQb
	 1n2z1nrFB5qL+zeDvzJto2PdDCeBQjtw8ACJedPPMKFXC2e5ZfIw5QQf7oRdOArSEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646075;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ky2RcX3lBNH+Bbkb4F2/bBWaFiI1EA8wgeTnGvElH/4=;
	b=YaXQEqsFXiYXjpEutxujs2mXAmhtE8GqagmGL3ghGC9Y/PvPtTQ+m+YrSG1euHVZLTOT
	 lt+BBUGEqKRRwM+rZZGSNVfpvMz0RefzHLGhrcVKYPybgG+90WJ0c3dLXTnSijonSGenD
	 ds/C03P4ieGjRzuBxcuQ1G63Djczy2ieKZXqmmj5stnUMi41bHCp1IMppNluhx75cOol+
	 gGGMcC4ez4Zcvf3KeMKRLy67566bIk+4iCpOYAev85m/EOSVB9UNlA8wY/fgCU0EEtxHZ
	 c7pjUZumwr92KRE8EDjCYYhpiOq6FCwQshixBI5tztITBEv/xZD2wT2Z89UNeyhrg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=giDCgMS2;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52D7606A31F;
	Wed, 30 Dec 2026 15:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=giDCgMS2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798646066;
	bh=uTeqNchqXCi7nUxdCq5IekMmfYjIlCCGimVTe9TuWyg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=giDCgMS28nHem+lJgRFwHvZj6op2hfAAEMQ6/45uJ2hqUhfM68xhOvpCUQF3fiYRM
	 Ioe1T6inL89Wntg5ZSp9lWHuIisu3fu+ocUmXpmTPLr2+PG1p1fusox4mutzw5dKpU
	 0pFQc8CWRzxwiscywfM+LPYU/3ku+SuKrptx5lzc=
Date: Wed, 30 Dec 2026 16:54:26 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Shuah Khan <shuah@kernel.org>, 
	David Laight <david.laight.linux@gmail.com>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] tools/nolibc: fix strtol() and sscanf() when
 there is no number
Message-ID: <e3b81398-9775-4014-8803-1a2461ed0f0e@message-id.t-8ch.de>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230135747.406694-1-danishkhateeb03@gmail.com>

Hi Danish,

On 2026-12-30 07:57:42-0600, Danish Khateeb wrote:
> If there is no number to convert, strtol() sets endptr wrong, and sscanf()
> still counts the conversion and stores a 0.

(...)

> Danish Khateeb (5):
>   selftests/nolibc: add more tests for octal numbers in strtol()
>   tools/nolibc: reject base 1 in strtol()
>   tools/nolibc: fix strtol() endptr when there are no digits
>   tools/nolibc: skip whitespace before %% in sscanf()
>   tools/nolibc: fix sscanf() when the input doesn't match

I applied patches 1 and 4 and pushed to the nolibc/for-next-next branch.
(During the merge window I can not add new changes to the -next tree).

Please rebase on that for the next version. I have some more nitpicks.

>  tools/include/nolibc/stdio.h                 | 21 +++++++++++++----
>  tools/include/nolibc/stdlib.h                | 12 ++++++----
>  tools/testing/selftests/nolibc/nolibc-test.c | 24 ++++++++++++++++++--
>  3 files changed, 46 insertions(+), 11 deletions(-)
> 
> 
> base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
> -- 
> 2.56.1
