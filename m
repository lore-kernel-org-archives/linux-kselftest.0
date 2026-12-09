Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796780591;
	b=eY/nQupSjagJwpCxLzoFBOIckrg4UdTbsUp28kLLTfTH7hZZNJ+fMe7Z0epwVXz0aj/q
	 IOINg4EaSFPOEHGyug99Ks14Szej5XDTktPljBXSc3VFh7VakJ5HFakcSjH/0Q/Py3s+p
	 aL0tL1R/Me5VzTRUBb8OTzmRhAgozvbavGJ250eOpLHWBOWc+nx1rejkhbA9QkHaGl6Q4
	 YbzD9RpsxqTTh8fSDizUVcNUxs0YG/UbrMiXnvumcZV/4qxSak6urxA/oilAKTConvUCg
	 kT5LEJvfdDlS127uE5u4/mhSN0A2yzt7WZRt6SjdCgDrbmIptqiJBO9BtPGUpMFOJag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
	b=rFnngqcucpx/ccn2DqaromHQYvUVKWhgf+hHlVoZm6ZCVG2dg2K7vAgKeQJOMY/g7Mp1
	 jPi0/rVIjkGBKfJ1HxlabVnBpt0jTmx7EkEIO/EwIwh+UZX2Q0anL4FpL+HtKsYghrMra
	 +YTGru6RyBHC8XwZvrSTChqMP4QyMOek8iOZaUAgepWmcUpXAHg5uFAmfP4oRKQqAoxAQ
	 EZtTnOpr7mz0Hc9zu6nmMeBl5xtCRw1g03xvENyx9+mfjtonEXOuFycQckdUkQdLwlC7y
	 pHhx+Fld2Ssmk5Cd2cg1W7aW4g764r4aAZsFPYFghxENfmVpM1wRUGh8U03PhUyg0kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWUh2Aig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B2B606A320
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 01:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B2B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWUh2Aig
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-53ec92375d2so185795b6e.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 17:43:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796780590; cv=none;
        d=google.com; s=arc-20260327;
        b=g6miDoftyC6NtHT35/8ypx4PMe9/ZOm8oa3ioKlQwdOt+OjRWFuUMSFukzuF7nslly
         raBVyc+DEXxdofTTnwdm/QYkkN2mlrgCbcVu6czCHZd8COceSQBsrcy/Lu5cH48yUNRz
         8JRcbwmD+Je/8lQNtgUrtWO2gCdoQsVf1G2HBUlNZ1Hh+88ixqE6yYOEI7b6P2V3dFfH
         I57WUjOadoq/r65MAK3UeR3e5CSUoUev61ZPy72HCExFNhuBmvixFEv/yRaS3sB3OFYJ
         pkp6eOcJJZWNQeFX45DAdwVzPwYHB8gyusRUKmXxCvcajRc26cKgip2qNR0pZyAWWNqm
         09qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
        fh=k2vCxuCNchCwPbXhfdRv9f+3kjqVb9vDOaxBt9rECg0=;
        b=ZaNEnFVgMAFGYw5SE4KXPW0zunQBft95tIjF3zP5/Vt9T1Y4KnuHiB08//4TbGQ9+9
         e32qoTeO/kdWj/Ca4yVo9RdD3CUf6vs9syxW2PQqPp6RNzO4741Y7fQfVVkhOS1M/7yn
         ivqkvqxfyWJblzquGGB/yFH1ed5lAx0YmHJOXIrU2yiz9jO73ccmOfE3a68/HilJA88/
         8gZ1PsgxFr64+6dDsqv1FlQW5v5Tcqi24Ovmihu5WVMcmVaIG67Rz5EnbwUgwALSfed5
         LUfuwoLCkFlk32eNElRMCTMOlpydhW+36P2XCA0wyv8sXBzvgX4EbzFMRifnHDOmCA5q
         5QWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780590; x=1797385390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
        b=ZWUh2AigBhnWCxZAV3U24qD1S52Vxcw2SGjtEc5/oIh9MSHpTIDoyoc4W2l9lqauYt
         Whp3kDOqbdqkwSuAIb0PfXe0hosUNQJpEVIM3FiZ3o6kMBSrZofCfZp6JJsH25LkqxMs
         ZhrhH2pLPLb3H8Kb6ZFKU00wgztLUJ4SYTeVia3+GsXIsfk8XmBriDt/jvciYUxAR61O
         FgROnfjtuXDa+7r7hM6B/Rcb15e7vVJ0BenpjaN96JWFQXZn/kxJeB2qQMbtyp2P+Bac
         /E3Fk+GfXXRKY2MT8mzm0m6WC3dmVNZk05nqzdDqljv3zH42+ee4IlsZj5Wr0ByZbWRU
         YCJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780590; x=1797385390;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeN4wY8dsWtKp8E7LXqiuyTaU1YOuVIkgSptKnb7h/s=;
        b=RUVOyHKhPNN4dS2vkEhL4Q8lVKbx9riQedYy9YMddlJuG2t0LUJHVOM52RXj4Xv1F1
         SdwKQsNirJ7UoCvDJtRzDr9zn1fpA88qXCUO+Wk1lsTsPm4ZiN+Ge3KLAe+iJM4GJKMi
         yDUL+TasnNr4roEJqxrSdTSxHuudmw1CwvXKuSRPN8/QEH7Svod7omE2gOQGxNBRUwPB
         xE/XgT+wLXeL1lypSRwMZlsfXP+4Z6a6QGlDnjE1zhlWupqW5q8rjPfzCjyTt0Ra7ZbL
         9UPAWokj+if7YWMznVeIFz8ps4GE92FVvA1saV1gsgbXclbqEdDlzPZcQd2gy5YeMcIc
         Ra5g==
X-Forwarded-Encrypted: i=1; AL+hErFZrjZRXh/LtRn8/5zHVYtZIWqSJXacsJ1iRZ4GxYmThOR6g5VyfHDEtDCv+Is7/pB+7/eJ6LlRrkkkVx7IGIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Ed6f6/a++h0Nu4diUpt+3foHb0ly9s9Rcu0Hx8DqLqHTmrqC
	tRqRbP2KbGH/TnsLE8eosN3ZMM+0XUa16sUsX2LlPwUsYkQvKvAFXD5iHij7XcBlBfXkIgcQVin
	7NfGqkEjTfi9ko6NstoPWEtqKgS4mcNs=
X-Gm-Gg: AZFdTZc36BsSgnzhS2tcFZ28NiTppk0dV5+u02r7LjoRwtDAtOIJ8eij34Y/AFb24cv
	vdtAgZ7edy+Tg5vM/cZgK9xuc/Z5Fq/fWQi00J7CmP2we1bpe3iguT+drxKkBh+cQQ1oXIRgt05
	OR/3/AuYuY6FBb6QEYmQa6rCzjl1I2OZjNA9M972vmSEYOCW3ZfS9HdFX+w+OGqhhj7l+AOJQkr
	xqRYgyIOY0PCzxEajovdif46MsXWEMf3KqR64C7h1rwCeZ/wP/TiLFL8kjoOlo1mPKMLppCskMP
	BgeDXLzuoUD+HaIB5mRb84BHtqfom7L6KiAtsnEiqs69iZL4U4z2BMwVfUB33rXxiAZ/iAxvlDI
	9lyHNh9ZcXdEAygHMRpMh8BqMzQWkRPkk9Xed1X5ibyEzGKwU33xMzqeV5nDJTwKJM4dcGNMVHa
	nNsIOVHxljvfubveKVwBbQdISLqunhR/X4RPZH
X-Received: by 2002:a05:6808:16a4:b0:572:d0fb:ae57 with SMTP id
 5614622812f47-57f93d9ec38mr971857b6e.28.1796780590045; Tue, 08 Dec 2026
 17:43:10 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Wed, 9 Dec 2026 02:42:59 +0100
X-Gm-Features: Aa3M54qa0tngBXvWWV26sCJ0a2sXYAvgUtXiaowTbqXXzIOZiw8cVccnGtaGd-I
Message-ID: <CACVXFVNqNTMOh2Z68b+w82bpz3NJm1VO623-2JPOR+BfHigevQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/5] ublk: fix completion of short READ/WRITE
To: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Cc: Caleb Sander Mateos <csander@purestorage.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:32=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> Hi Jens,
>
> Since commit a8a79eba22dc ("ublk: lift checks out of
> ublk_{,un}map_io()"), a short result from the ublk server is ignored for
> WRITE, and for READ on user copy, zero copy, auto buffer registration
> and shmem zero copy devices: the request is completed in full.
>
> Patch 1 fixes the kublk stripe target to commit the full length.
>
> Patch 2 fails READ/WRITE with an invalid result, so that partial
> completion is safe.
>
> Patch 3 completes a short READ/WRITE by io->res again and requeues the
> rest.
>
> Patch 4 fails a short zone append.
>
> Patch 5 adds a selftest covering short write and short read.
>
> V4:
>         - fail a zone append whose result is larger than the request too,
>           in patch 4 (Caleb Sander Mateos)
>         - add ublk_req_is_rw() and ublk_short_rw_valid(), and check the
>           result of READ/WRITE after other requests are ended, in patches
>           2-4
>         - narrow the scope of unmapped_bytes and fix the comment in patch=
 3
>         - drop Tested-by from patches 2 and 3 since they are changed

Hi Jens,

Could you merge the above fix if you don't object?

Thanks,
Ming
