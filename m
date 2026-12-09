Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821227;
	b=5DpGvKTDvOsbmIhJpdjDfruBNY+b9nNbaesgypEOfM5bzkjQQfhtGeBQ+lWKUcdPpCg6
	 Z86NQDxzIu3hVU9fFOV893QA1RwzOYvqg2pCCiK8S9dX2/M46rCM0UvzY9gdGvJosVguv
	 ze3jV3xR+l0kn/y3vptYsSnOjM84frOTBBExUK6JLirH7SrgW4yiFv1kazAHWxT4lcKFb
	 xGQjlKGnUGdcnj8p0Ugo/dBuedl4QRqgBLRVD0Ox5mO03X7j7JeINJnFXnAhPWqA8dlI0
	 OVEeAV4p1fHP3YbrXp0laQayPgd2GLl02kS516x+ByNrC+oOqJt82rVqEg9syWi4hzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
	b=HBsknYaVzyb00eekG4sL15t+CbsKPQPj68scLuc5N95HAsd7mH/Y2gV90pHoYMItXx9P
	 ufecuW70UlV6Vg2SzAnhbomxDRR59noORidPDOMKEb4rfqf1ngytQV+fGsN0tPiGlb05s
	 7GfzB5YVH6Ppp1cEB10J/guIEnk2FMOSg16NLK+qh4FsXCnlD76sWDaO6Kiibd8DcV8LS
	 f0GSAQHiAWufniePGaGDrXXuQXKN47VOHPA078Jl7D+4DXRRK+4BLhSUwqSD17MOt3aPx
	 DICf0tOPfno0Z9e1c2GGBUyi4f3FUAU5iomR39jIBflEzOVetWBZb68a3ZEp3oGGBBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=hryopZIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983A8606A330
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983A8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=hryopZIj
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53664b4860bso8309351cf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 05:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821225; cv=none;
        d=google.com; s=arc-20260327;
        b=LYZT/N3CLcNpG0IGkTpbQ5d/ghn5H6aKquxVYeblTuRddLQnibsKQqmudfhlckXJAr
         F1eG6rQTPZxzUj+1Fqtr91sG2T9C5t6xYPkwds7QTkv0aBcnr8VQKmgKWlmfJqfMgF0S
         uwNL/oOWTAaO8IsNQDnqwFge6HnFfjLkJzqL1I72ysjRDHIaMvuF9r2WInGofhvceCqO
         /SdLI5GdIseqVI2gc4095zN9LkVPUdgSV6kBfrkvswGr+8vo6g0kGuHWoc09JkaOl+GD
         e1xPz2Ks5OL4Pxcy9Umu0QMzzA0ZDUuK/kyesTyhADzNO+O3xpeliU+JRNeaxmT3shxc
         QsbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        fh=koXgq3vBAAlsGOD8VSbaywJNWXyIHXm9abzUkWUYtRQ=;
        b=kvuECgKcddd/j6q3LCMCwN+cCHENGwtOqe+a2CFd8zqsGEXNiCF3xzJtoyGAB8MTK+
         IG75RsQVjMFYR1znBA4SaaBO4Q2WAg/RoAcqRjRJ0tnFrrIINZTr9epH6sHkaSzAbUCc
         P/fkwIdWW1dRs/hnKfU3MQthqcWvIPTlMhmibUCfpsgEbjaoIHyruYeVq95lOKTuhcwR
         /f6WKpadHl8CQNjGikXckh7NzQzGIcDU20Rq0Kb27bMg5VMqqkQW1Rk6klogofM0OYwe
         GVsHnnsW0adj6MRvaFmmbPfTV8XYGf+iEekHDrRGvQLlUdNP2MBbgVujMkiEwQq2Lzd7
         IgIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796821225; x=1797426025; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=hryopZIjnOYIo9a4UvNbUI9DORzHeciymOA2o+ZyFrIRaJXp0BK4xGhnTXVoULhB0x
         BuDmmEXm42ZPWoSVcyZa+RnWU9kZqaLwyAdguFVTcjLnhv3/MgIvkjnMMiPN75LJSNXu
         4PqnTVBNhn6/I2XQOVYQUaM6p8SErYW8Z54NQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821225; x=1797426025;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=hqktNZaLpC9w0end68Lq9b8O0o+KaKKhp64smNt/9Awcg/TT0l52gJadLHaNzTKkd6
         2HJjwuoaZWfyzc81CHj1XE7Kn9Vy6CwVxu2TF4H6EPTDjfihY9yJMxa5sXUT/1g7ALph
         BKED7Qwz+qFWoE3tECNbJlo3xqAQe7gvjIM6+wkH8VVbehbaGg/lmmnl7GUaaiUi7gm3
         qpJ7ri048JJRx2g3XfYcEOYYEQW7Ju7PnY/toJEPUQsqVoQHDe4f3gYEvbo62zjd7YND
         RNWOAdOrYeew+UIdtQXyI/EcMr/vtdrowA/HSXkZHADmITbMcN20kwqpLAgz2+orBAfb
         3oHQ==
X-Forwarded-Encrypted: i=1; AL+hErG90VCRRj6RhUX6z0LxLXvUD7Y+qwGTbD8LDYlYhPdfY5L6UeCf8FKbJwR2wk1DSL+P+EBQoXCFof8RU4LelFQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QZZzP0dbFGKhfP4fEV/1hmpcX+jHbD4uKLAag60t2mUkrAOrc
	WAqCS5tZgbXne9WhOWNVFxG+7OCY0ZhqfYRy3KVelKXFU8DHvlfE3RclLQV7qGPE5fR1o2FQ+ac
	7hMoejmywMQ1C9WjDrhT+d4jQr0/YcK6nv/WFrnaWlw==
X-Gm-Gg: AZFdTZcIVKscznfdvXKcaITlkkijV2WKRO+GOOX6VLAD/FbuL/QDwTTWomGQANUB8oO
	vRDV4Ky2x0Vsy/dYToK/a0oN7LkfZXJGzGy6cojwiLs0Iu7GBzgnYMiDPk2PoqTlR+gwfdsw1qV
	M2J0n/+fHvhIEieZ1gn6MYef04FjJuIGQwYTWoD7vc4vhWrGbaNrnRR4xwY6OU6Ygrwn2nOfBoN
	zRCFh6kKaAKFLdQu7+d5sgUT+BfZsB81GQ9Hys/mJ8eL8O1/hRCsLBLnyoAi08U6l2Z6xhdzxAI
	SUQA81x5/hSz7FvLgZs4xo3w0MSRP9La+pDkCP8zBtdE8hzry6k/op5PEFgiHmoeaSlNpM69KSg
	n1f2Ua+gutFacZLqZdYj0GjabfKKPpDfcXR7LmRaWYAwkQFWnaGCkUseG0VaBxy02Fr0/QLTZwf
	d7yV1G3gJmsElJBr0C
X-Received: by 2002:a05:622a:1cc8:b0:55d:3648:a107 with SMTP id
 d75a77b69052e-55e7da59fffmr31507781cf.38.1796821225442; Wed, 09 Dec 2026
 05:00:25 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
In-Reply-To: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 14:00:13 +0100
X-Gm-Features: Aa3M54rI0Z05spZtEyShBU6fxTZeH3d3-wD_e3z_ooyJJGZ0ucTO0V7Rw6XHcRA
Message-ID: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a
 write-through extending write
To: david@exe.dev
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 27 Nov 2026 at 05:09, David Crawshaw via B4 Relay
<devnull+david.exe.dev@kernel.org> wrote:
>
> Since v6.17 commit ef7e7cbb323f "fuse: use iomap for writeback",
> a write-through pwrite() that extends a file inside the folio
> holding EOF can return success and lose its data. This happens
> when that folio is dirty and writeback of it starts while the
> FUSE_WRITE is in flight.
>
> The mechanism is that fuse_perform_write() unlocks the folio before
> sending the request and only updates i_size after the reply, and
> iomap_writeback_handle_eof() zeroes the folio beyond the old i_size.
>
> Patch 1 keeps a folio that straddles i_size locked over the request
> when the write extends the file within it, and updates i_size before
> the folios are unlocked, like iomap_write_iter() does.

Please see possible deadlock scenario spotted by sashiko:

https://sashiko.dev/#/patchset/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d%40exe.dev

Thanks,
Miklos
