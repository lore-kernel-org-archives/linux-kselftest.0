Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632630;
	b=E/HNi8D+qOXDy8qzzLEal5a3k0YTugKUc8J6SZWDoT/U1xoUpb5+wnaXhxdXBEG/47rl
	 wMlepT6Ro44BmcaUQcWQKVbiGqzbvIm9OQ0GbiFPS3ihHYwcJBymc/FQ7GfPAjUK+luqw
	 2W5zm6IpDLl0dLcBijOGM3ViWGnkJZFghBVU5J/4mksWdSxm1VvjHUy8Uft6NB6UC+zw2
	 hSsjXgFJo7jx9k2v0RV/CtJCElGqNbGj+LrWMflOSp3CrsDint5KzKuuLIAaqfht6iWWW
	 ZU4rkSKyEncdX4PyuCjTwb/alxIQQqdJ0HojfsMzOQjAJ1Yby2O9iGKuu67RtmmVVpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
	b=y3RbunICJwT6nXxXUwO86EQLHFaqiKZVQViTM3KcY/FgEJA/0mBC6WY1K8bdTcDiza+r
	 J4wflKteGohvmPfMaN1rKgUxOlNMt+AEWULOhUXlox4uffT/XZP5TI/cp5jZcAi0bGZ93
	 GweRCol6ZsNXI1B7creEDNW62tdHBi4orRF+9N/U3dnhp28nBq7zpO9lCDPrzis8GGeNP
	 JfG9lnmcWC5+JzjE0kDPECdZgs5E9ZaW6OUA74b1642bVXaEBdBk/5kDjBHcDmZ57c0Oe
	 /dOaQWuCTnWa/G513AN+Kz2L4RKJxAGms1mSakdrXTqnv98EFbi9eS/oB03PPHqKDtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIancjhG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC3F606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC3F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIancjhG
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4c1ff2eabc0so115955b6e.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:23:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632628; cv=none;
        d=google.com; s=arc-20260327;
        b=nB8kqi5kXPd2WrbHDWfMMLOwjBqY79JgWc4kCpEFgHGgD3c/qC9QsvYofIMyLdBHhS
         MXcc4ESVf8+rGMaUa3zqnf/FD7QOi7XBppt3QNozga9VSghkizgsaASBA3dyaW/zsWMh
         poXYhQRyQiK3NYw0WUHgyJmCOEce2YNok2yW84GP2GfRHUSFKSyBj7IUx3VHDC1Q5zO4
         y8lxhBfEGm76s/HqnXFPmvncf9Cb0yd9HIN6ycWIvQur0LdJbxMvKmvjiHDrU0HLCMie
         pIvY6RHPb7iZo1Bc4Tf7V4UQFxxeithH6OeV2GNFGOh0K6A/q6jjmAweBxEhi6gpsUo5
         +t0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        fh=tYi5KM72maVams5FWtzAyp7zAqnS2B7oAkVOPDruJDE=;
        b=ZVvJPPq9KQTa6SrQSdAEKtjRCB52BVMZW+xqB74eh903hXKxX3qKZ9zHeYYjnv6pw0
         z/0UuYcuCifVkw6gGqAx3TwHqr100EV1fS5GzwuXREcomRdjBPiqdxnZwPlnvCdqS0VY
         FGTQCDpSE9Qc4J6oRKGrc041OrDxGye14EJb8icQRB0R/EI8a4MdmrnUlqpnnBCecCyl
         z9LVqfrWue/RoeU/hAtPtnmiif+n5zWRnWPIlaVdYjqsJhG7sR/bVYl7r59wqpH35l1P
         wEqPjE1ScqeP2hbh3qtuTjQBOSenzKwIDYJjY3fg1tp+p7SHEKVLWbsG9Cg/0MmRWmuu
         0gWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632628; x=1798237428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=EIancjhGuMknDa1AtPwtpNJs6IIHPvN+TyIqIqc6X1ab3PGajPj8au5ZBEPmA6Y//p
         U7rY1iIDxMIaGQooxEeWePAYtR4R6B35b2nbpC5OG7txk6uRWHvl9yyEgfxub0TNiI4q
         Yds06f0zcuO6W4JYoYe6da4FUvn4DWP52w9eOc4G+B/cTtqOH9YkgCpjBi9Ka45//NF+
         lUHO3ELjwsZQtYpT2LQ0fm+xgmqxCGL5Cj3VAS7mbpfDgZALt0mB5gYnFrfkeBF5C9FC
         0CY2nm7NsnDZ4PoNK/l0U6I77/3O2oDCi0iofgBuhwjE5JSSVlHlyKsTM5Nwrqq39Nml
         an7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632628; x=1798237428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=kUnbcsrwPRE+G1a3aVNC4Ldn2NYlRTW/fYpW5mkzlhMEvohqXykg1T+m48I68ioD/v
         jIfK3MyrbN0TPrEsdJNyqV2xyNlt9bDzpfN4Xpr+kTfBLwy1vD44s/xDVgXzFuSQMcAj
         C80gXQ9mxeQLcPexoep+URtqpkcy1oco84NDgS6wiegpthY1QpBSwX1Ut5lXpBjfRJp3
         4eNko5gMw+Q8zioSTwyYXHmJoOrfO8+zyNhfsqKllhdslxHcs7kdAmHt7EgZFS7Da7W4
         2l4Nr5qk15RYNhMtuD8mjRTBtHGhuQmQcMi+Q1y4dcflok1/O2Uy4b8yUTT4Jlu4JCqR
         TxoQ==
X-Forwarded-Encrypted: i=1; AL+hErFgZTom/wDUaXBwlPTo5gRntZt9/zyp18WDh+7AS6B+Kb72pG2gg4VCLLZXi1YYVpUkAFwiOUDRsknSZfX1o6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uENULPViNf0EsKCPYuHLJNm6qRhH0jXUC40TmfcjGe7v6r9cdv9
	rrH5O/EWRRIVx+i2pzhdkEhtj9FeWhiY3bJX6Ht3FlY7vnrTcZgzIV66lnWaMBZF5piEMDAXE2H
	2sM41mjQ8Lm4X0NaLGVAvBndF3+S3DaY=
X-Gm-Gg: AZFdTZcH+BeGx/mZD1xYRyma3QjoJWFmP+FrwDgOQMMDQZtC+UbdeHiftQGr3Cicknm
	Uw8F1P92keT8h/SXahRT6wjUcYAsu4mmvVDsVZW1j3VZI/ku/zj8LI1Qs1o2ONEVxinrtw4Zgpi
	jFMj0wUrA4/8B6Cb3VaTsH5AhkabYk5estz3ksP7N0/JHwNJqz73MnMcixbLA0KQFGXDaXkDY8F
	rUrsIN+sr/SIkD2ZXUctlmoPncflPP1z181o2jXGnHiu2Pb38PwHNHqdpwhkcEMZRzg026Z2EAj
	TOHrNgHZ4TKJ3JfTAb7iCsAWZ23sWFyQCe6eHerJXfq5XkCj55iiAK1zWIEw0WfQqWX0yGD7kT9
	e+M40bkwIMm1oJZhwPzfVutybzxeqsU+CrfdfUT2Vl8ErqSGE7iDfEnyv/BsGAzfXNup3UeIScw
	==
X-Received: by 2002:a05:6808:150f:b0:572:f9ab:c2c5 with SMTP id
 5614622812f47-585420ac9cemr160806b6e.4.1797632628266; Fri, 18 Dec 2026
 14:23:48 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:23:36 -0300
X-Gm-Features: Aa3M54romznDVAcA7ckhk6EzVvoM86uPJimPuYBOLCfn4CkNI9n1JCY1xiezc4k
Message-ID: <CAGSyskUPcTCFvw4KbCNC75pgopoR1X2FfmgjMvsON0Wzm=WXPQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/4] netconsole: show the console of a target
 in configfs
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
> The console of a target is called netcons_<index>. One needs to know the
> index to find the target in /proc/consoles, or to set the loglevel of
> its console once the per-console loglevel series [0] gives each console
> a directory in /sys/class/console.
>
> Let's a read-only console_name attribute to each target, which shows the
> name as /proc/consoles does:
>
>     # cat /sys/kernel/config/netconsole/target_beta/console_name
>     netcons_1
>
> The name is chosen when the target is created and stays the same for
> as long as the target exists, so it can be read before the target is
> enabled.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
