Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632722;
	b=akA5lKh3pL4nu+iNmbjzuvuIXRfPCIPW7/W2EKPlctkUUOiOvMw9mghLLbi1lYinwCWC
	 93HQUxXZjE52YxlfqLRC2Gao8OWz4riUBB8nrogTAKqf0QV3SFNnYGfaqYtl3GLZK1Zrg
	 rzSVsYjOizvpJ4pzRK/nE8IpzBLYaMJcLB+R2UyKHt73lTHLUSgF/Y97A32LIbHIFQ3xw
	 uPp5SEYygsnlAA5+ytmlPo4N4XG9OyfESVuMSQ9VDcbVnR1HqtwiiBBwvl6qo611ChUOg
	 XzCrWndnYUsZLrqf8oRH/i0B41jxjSgV7JpG4OgQ9hGDLKtiEKK8V4VlWDkzDgO2+Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
	b=vFzUXSMHI1WGwRpGjjncyWGiyq6hhQV6NnOb6dhSbPOWANsh5X82/Uw4uFspUGiznK6L
	 JrSM5N5P190LfzJtaQ0Mb40a3Xco0Rk+bjdtJSpakU+DkZ158aeS2KruCGAKrNZ/ppPtQ
	 34C/mf8J8xR2XVLdm7tsTApplnkPbWlw/xLc5jKhppSr1C8hNVR3uaSVgzdlZZCphnOk0
	 tqdWs39kFYDJj0uL0UKlNU1Ugvi8pxig1jOQhqzQ2NN3HVsxO5VIPux+NgeNS5sMmt4as
	 OZCSy/D1q15ueLSjveErvWD9SGqFjRJfhqTt8so+uQotaFrD/cg/Kk/3VH8X4xx68WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83239606A331
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83239606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4e5c8b3facaso118501b6e.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:25:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632721; cv=none;
        d=google.com; s=arc-20260327;
        b=ciKSH8zx3ZqOHs/1WaSXe/rHYW9SfRT00mHNsyWOKpIKWBQ5nH7EitYaThnu8YoN0z
         wxywi5yYnK3UHQs3iGQprM28EPdu/mKjCgJbs0IHpFdnBgx2K62Yr7zFVpMblmy1Vpl8
         OB7iH1Xo4grPMKNzVN4l2sne+kYXtp/0h172zMyz+N+osal21jwQRt6mtERAn3QuNEYj
         pHi57TmLzvic2yjfx/8KdD6C+Pe8oo+F4JoBInIHZtAn0jf6z0LqqXwdjrPOEUQE0pao
         HpuXUrSIHuwrRXixiW925TbJE+wtY14qdMKktMLTHF3haCwTlnpyyJg1shXm7/0elVoA
         CoLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        fh=ReoWMb4kyh75No0+jyU/Hl+7pGaz9ljli380E/346g4=;
        b=SYirAihzxvbk6wpcs8fNKfeewnnGExtwdsCIZ7tQcIBAWArqn5Ew/foRgl1bZcex3D
         3SKW/xn+8OqPUW5VLagqwuKi3UWKp8Qu5ikOFULyaf+Me6JEpoO3FFPNjdXCkBbomGUf
         Ps2eNUzOpLg8U5PYXH5Ba8BRNbVzmyKBkZnLty2wxQzs9ODJkgfydX1BVehzTyeR5g36
         oCor/dBt6ggAn+rCGkdXJ21ZoLGpDyzeoZGT2Eu6vAS+QXVEYwyYd8dGs8j0oDeUP4nJ
         FUPXslk4yFhBWq2/B6RjuYjAOgAV0nzEHi/R6EAmHEO38j8mUc38xdjiHo8pPVuerjKS
         bo5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632721; x=1798237521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=KoxC6B5eEJJ5DOO+J48ZvgGDlJgNvlitZ+uq1/hTSf8oZs9ZOg5gE4xfT0VngIC3K8
         fexfRkD07zuT6Clo+K6xT+2DrFQNzIG+D/qsq5Gg73i3OpralI0eXAvuqJVY+AQKjol7
         ZfiShtVZpn6jEFWvFASraFoatPSBP1ZnodoM0h5NwCWcq1EVz6UBWU3IAFToecZN6zFL
         A46yfZi3J9ZREmN5Yv9THrWxkTe37H3T3dPBCJiWXNzLKt85wPGmqYX8jGtpfNCa/Apr
         1lKZfzbT3jVJgj+K7dtR/RpeVLPR7+T/oZzkqAeR9Ut/nTWDHXilV29yBm3hWJnZYcBM
         M7cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632721; x=1798237521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=TMJxMulF5uK+jbipnDUbYvsJSnKo6QopLp4EBasTWT2iKH9kw7RDRX1/PTgtzFbVQa
         167Ntjyt1WhOHKKE+Z28tH8AUIBQ2KmSyr/M5HbwUSEC4pzrwhOwzZ0DdaQMpHK68yxp
         8ZLbGhsX0UfHbwlHnbZ17bH7GqOP/wB4NmSYtcZFx9b0AtEZFQ8qcYIgRxor25X5go+K
         3F4hHcxgxaxaun28mJr57zAo8Elnn5hWbyV7xPh9t9LuUSabIgdhcBwKf96om3kVCSZd
         K3yqyagxehjCkPrKCEmcq3eUrvBYV3/QFr2FTY75tvYlQLIZEkwFhEWR/cCkr2tRiACo
         /Ljw==
X-Forwarded-Encrypted: i=1; AL+hErGXqyud+xli0a1JtLh/ScWIT3n7CgQ+zDRVz1B3m7XrzubqbW7bfJkCJ0IA3HzxNVlBm8py1qzZGoQZjsUddHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR7iAtcp9sVDcjH4rhJtO42j+zQn5lKb1V/rrDAeLuvYg0DqDd
	SFXfl+RKtoSu+537M8XrtFiAke21DfMnHSMS5VZCpKsFtv+A3PYKBSh/e+oMHGJO3vZci/tDO4e
	FIDBxG5m3JoeMzfkY5CdqnHgkRQNFBqM=
X-Gm-Gg: AZFdTZfHPdlZn3xuSprj2uwtToZZ++4Ga4VMiuzdRQJFzJWmkTxdPZz341FOUMBj2hL
	4L/bPfNGxvxVNDOETwu/ujMjj8Z21EeiYhKuX7AxUkPk1CJ08vMMyVm+2Y04R/lHt8L9pCFA4gx
	DlXPNcp4c8CVBy0Tds2pZT+EXhi5QKqYcbtqGtdHG4QBQ2zDG+rNKV+v0WRJn4tBwLc9Kr2dtUU
	KwRET58TBukAKgscfmSLOsmLiB3co6iRl4mGb5rn12aLA3kMD7gtdIlOULH6coLU2GFy+UJerxj
	rnjKrY1NnyNux2LkpHdppCUjr6Vo21TKXu98/a9hbRqYdH7VvEXATM/L1wwm9L5JtgwOWm014Wd
	X/eKRMp09I3FkZ1ZihXu6HicHPSD7bldXqjz2+A4ICiFFFyjt7th7QMttAKtS6VjJxYYEvRND/A
	HDxLbAMwviDAI3WgsIULY=
X-Received: by 2002:a05:6808:4c04:b0:567:de70:d493 with SMTP id
 5614622812f47-58542b0f978mr155930b6e.5.1797632721374; Fri, 18 Dec 2026
 14:25:21 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:25:09 -0300
X-Gm-Features: Aa3M54pgFQZEQhcuMmnpJfFFDlSUxv4K2YxG-e7LzMrcgIiFqMAH072b9ymy5mA
Message-ID: <CAGSyskWYsHavC+328Xn8XJCgPb-3qxrBR8e_a7NdTvgYwe40CQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 4/4] selftests: netconsole: check that targets
 get distinct console names
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Add a test which enables two targets whose names start with the same
> seven characters, reads the console_name of each and checks that
> /proc/consoles lists that console exactly once.
>
> It fails with the first patch of this series reverted, when the
> console is still called netcons_<target name>:
>
>     # ./netcons_console_name.sh
>     FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B=
_alpha 2 times
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
