Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173911;
	b=mTCk1b1IfAoBfnrhz/wrd6WxkQ8I6sL2FUYmYNtQq59WoqF0+wWUarF4FQJ/y2NNw9r7
	 bYsAx4OQLdEbT24VwkRfhgzCWuES59RYisX9l+Xjotvj2DoOiAZzqm/ynfBt3qNpY/0+v
	 HPZqtDzf5mpmba8M9RNR9Lzn7Rig943MX4Vkrtfcmt9Hv/wM6A4MY2CcUP+CpEIFU+GqD
	 28odDeQ29IqrWaMwKGZkWcA5ujlpVshr+frDpE4tUnf/nmT2lQJLwxUozKEaGYXNNYwBW
	 t8hTjovZtsWF2mUo/an/L03n82SZtiaZVsGvwy1ZCKJskilrnm6dCKY5sPh5/7S2Omw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
	b=UoH/J3B8p5M2xVNqmSpH6Yt0yfbq7HLAm+VMjxJ83Rc5KubgClpCu5sTYsnI6LAbP8pU
	 4hUX/Hp/7G4Q3Af544DmIFRDaaiCi//mrfylrOrledInlvoEmf8eQnCMqlbcJqwB3oemo
	 sueHwusf6l3Ismjk2/3jUc1z51B/dy7EEgL3fgFvg/QHekg31HfR0llWE96j8nDeX+QiA
	 n43lbZueAoDPgKsdQKU4Og2Hg1GSZ4+C/Dooi/g3zEdGhvFJOWV2AyT+Z2FDvZNbPRwrH
	 HRGzm2hsExY3fQleVdb/qH6ULMp+/ikjkzACRnPAK97jBPT1LyMVnawqB+yIjYn4zVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F03606A329
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 14:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F03606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71c60b5442fso618489eaf.3
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 06:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173910; x=1797778710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=BdfWTeIi0u6puxnD/7aDUf45Pf8znU412yxmknXihgLk7vB355/8Iu1sQ1IUgBSoSz
         RJ+jMbTD6y8H5r8YXzEeo6IHwyrIEuxPmLC13FHujHOTFbjz28T6CXKJfBQLx03aGEwc
         tz/0EAzwwPL1A5p+sp3q6xu/ilK0eJXn7quOON32a8iGzqYGcUxml6ZXyNGz9cteKoXe
         ypRRyn+sAxqTzRNW0RIG7AayVZzM6nhhcnaYjVNA1+r4J1+F6Z7wfswiBZw2af7tRCd2
         O0ZbcBMHBpaJCOi6ZFVaXVd/+RkkaEAbUSOt7fZrovo8K42nV3vf1lgwyFPNtf0FtYp3
         94Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173910; x=1797778710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=PmfXXa4TILYa+1tj+ywfXv3S+QYwGwXCHMDP4HjyVu3RcmKGm1+ESfhc8K2l73YUkG
         rrBIFpInz7r3DRdzUws95ejqT2juYADq2BFkeKJfB3Y5glWKNcoWGBY8zyBMDPEOYVpi
         qce0JkhWuORPVdRhR1m4SluJQjCoSERZ/YW87ztlEwNa/gjuSvDmKebg4qjMtS4kIdQ8
         xm9Q2svwJXCMO+uYUtiEnIWS+BmNtqz0ghn5D8IGi+Eto6UTfa7CZBANIGULdDPdBm9R
         f+B2qiEiW3ml005aAIZAqnbLezs1qVquIX0OIQv8/OOr0TRs5yTWx+4SDi6ViOdQ32Cn
         Pv7Q==
X-Forwarded-Encrypted: i=1; AL+hErFAjhjEet/ZfOBBMoNOQKcbYSUH5NXOjuD+ewd7kJAcx+1hVfChC1bMjQmAfUe5SgZMJ94dMVlGgvwAiz76HJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/K7Q6dpq/KnRvkcR5FQPI5T/k23GRpYUhlpLd6J5JSlHjGL1O
	sDVcNPVSOdtgxOp4RfTqvI2DyaeoZMG/aJFJzBCApAykKKMsdzj0oP5q
X-Gm-Gg: AZFdTZccAFr4cALYF7JcHpk1kcZTOtxlmKhFcQbquU6PRUXveTBrs/lbS6Fz7mshDbe
	jj3ZtBN6rc4C9sDhMW0HRLhM6WrLNjPBoDzaDJ/VDrepWvhThd0DE5CTTOGhlDugW7SYKCPZg6a
	fEBPd0kzmMktURv6FVI/j8FstmV6sDhyWLv71ZKsh93ZFzWGb5y/iCB9jbURriTwJrbR9OQs751
	1Oqt0nUuY7zUDX5lxsmYOnwhdaGdHZwGOu1WZViI4IgMch9L6uRTpgJ1PZjM5v4nKFCOTUVITKt
	KsauYRbWC2gJ5+pFxBKvoMUDK5AgEsRU9bdOJBP7rKF9VaRqW4Pna3Cr4LaAlDYLJWp4blzEthw
	jOkiIZK5BqzqCtIRnTSNwrCctlKIQ1V6GbNbDcn6CLsHYj6oRbBvK8xxtSl7x+d10vhyOhJExxU
	5s61bPlDVsOSxtSnJchYzlIimANHQ0KexuFrjAaHRG8Epx0K8u88TZVQ28vMHITsA0MJ6dCgAbO
	E6rl6dl0A/q8wUzD9UE9dvMPaSK33Tm04kPTAidcVmYRxT5q0acKzDEZNvWBpRsx7qT2qEZ3R9k
	lBafBWHYESJFB8ynz6L/41geuet1lYwJzjctLN7TmM0mC9XRISmn7ge/M7D88T6WBuvG+8Gdp0W
	qqkTHNtFAXKbqcaTW+DynZ4etY/mgnsIT0++zuToMx/a5NncrrH9mKHM=
X-Received: by 2002:a05:6820:2016:b0:6dd:9701:6305 with SMTP id 006d021491bc7-71c5fc9d404mr3764467eaf.65.1797173910024;
        Sun, 13 Dec 2026 06:58:30 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fda084csm3473216a34.19.2026.12.13.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:58:29 -0800 (PST)
Date: Sun, 13 Dec 2026 15:58:18 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-ID: <ax6yivwZA0cTIWIc@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140538.d235cdb9ec748da8@gmail.com>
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
In-Reply-To: <20261213140538.d235cdb9ec748da8@gmail.com>

On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> pages match a registered shmem buffer still returns
> UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> buffer index and offset in iod->addr with the server's buffer address,
> while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> The server decodes a bogus buffer index: kublk fails the write with
> -EINVAL when the index is invalid, or if the bogus index hits a
> registered buffer, the server silently writes wrong data from that
> buffer.
> 
> Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> Documentation/block/ublk.rst.
> 
> Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> Cc: stable@vger.kernel.org
> Suggested-by: Ming Lei <tom.leiming@gmail.com>
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>
> ---
> v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
> instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> corruption when a bogus index hits a registered buffer, and document in
> Documentation/block/ublk.rst.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>


Thanks,
Ming
