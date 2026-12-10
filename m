Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925100;
	b=TLv/4GaAYMHUEYYz3RGL3xS4qhBMhkeZA5/V2HmgkbO2wlurbjAxgCggQjogDoJG9sbj
	 U0m+Ftwh5KTtakcYdWhlgq4XAly7Xrlg2TLZfcaMdV2CSu8twqoyG6yFMkhQI6mWz6GpE
	 I1PtS/a+F+HqfQ4RTACGU3yBPNU9NvqNf+Z03q6mvAA5Fc/G041lNgIpszAvkmumV68LS
	 guiCMD/7V6hjQL6iqmln4QPtiZcgUyKn8Sg8QkLLwuGK+VgVYdbAqfr4UHI0fGYcWRIxH
	 1c88C3ADAPvor8QHsRJVju+yJJZ6NaacmgieDCANMzivSbjEEZf+a1NrirYY3MOGQFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
	b=grUgSywPp2kPALNuLWcz54rqX2njaE8D75fzijPzCbR22Wpj6VDtlMGq6hKTRJhy9BOM
	 xWOUqs1vofnCcM8c0iKK0Wkg/4qXha1Djis+yO0A+29di1Kb+VVjNbcruF2jsUcO0pl4Z
	 CKT5womd4KtC6AttCgfxwCD9Xrn5LW6Xne6ZHNV4FVh2Mfnt9BtSVFq+al3wo+u4DrQo8
	 YstkdzcIm6rNRIaGcjRWxmrpGPy4ISHlrwHQwF5yy+BuPlZZJxPQb4f0sj4Gwa+OSjfNJ
	 saAwZC4NPctxvuZYj23q7QMXDDf5o2W5/R0X0SboPXehHqJWfZRUAVJ+RsvYOulk+fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCakoyNH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B8D606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 17:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B8D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCakoyNH
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57297a3f099so8829b6e.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 09:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925099; cv=none;
        d=google.com; s=arc-20260327;
        b=OLdLXDHwInEc1piBCCVBGZL8IewzFySd9e+ZpxTV42SucdGzRWA/m13aRGaaFMComp
         Breh4WLWGsnY86EJ7bNIvU3o31N//s5kGUyBXHk4xdf1947fq/A7jGs7lVnGJW0iAGEQ
         oCGQpq3e7CxbtpccLOUhun3ZKbD7HyAA/ES0z4X27HQjEVROGBfZiBTOrXrRW04pIzFq
         H0/StYlhafmPGWesC1U2QtqaZuXl72FGMaoBvKTUHOXnlvXjwgQsXp6N26KaKX+TzdCA
         xCrw9aGQCLf4T5L3R1Dt8/GgRkcWHvxCzplhIfCfUYhJ/ydQUwsxwab4klNPc4JFTrl4
         AjvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        fh=Y2UCI0z8+FV15TGuh/9XEFgZt5CYl8GVV+NFqIh9N+g=;
        b=NKHxluD6pNoaI6p9ZLhqtATwc1yx0v3InQ6a/Vh62AM/61PEnNUFx7E3UlrKCfH7S2
         l23QtYpx4UUayLWe2fTvtMuw/JbsIcUXDseEAXqdGG8sbXPcYolFVFUFj6gDJbmS1j4/
         jSahllLtXhkw0Ddht/RDs+dqdQAvp4jT6lZLg6L0fU6wFeXYFoVS/DN5B0XkcXriJ1LV
         8LpUMh05CFz0Jl3g2XaeEydDPUe0+HSRCuf7Qu29aP4h9vkgKLYvfXzT23mxPwiUltQQ
         CFTCaK4WRzIMva4R8zb5OUVrWRUWVLtC3tczIFJzgvCqyJZ1Xj7PhDFlU8eo/9JvLQ+R
         fY1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925099; x=1797529899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=hCakoyNHDXHxqxBtdxvM2fFrnqx5x7ma+Y4MAyRtsAxuPDXkaF6UA0NWJAka0GLOXQ
         B7gLOEMAcGu4U/DY5zI74R/AxBqOEtsActBZ6M03yvf6QPLaC81wm5l93UqBUo22GqhX
         IzusXmPXf3EV1GRYpoZ3eUp3EnCZe4IAkaE95FVsmgRbEv/bsc0zq8sARZ5bmYrieRlE
         jAaWwZkBsHY3wN8xBru0WKHYFVZJmXrlimcB3Oj0ARjryOHxgfle+EpllPkF0C5jbon7
         ydeyvBtpcno9Ve/7LN5wC6BN+i084RZBPV3J+EkefADBiV4ac/yNUPS/qen3Ykms/xdV
         MoBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925099; x=1797529899;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=BHPd0J6zFFDMz1uplqa7nuMkerjrnoDnULddoi58DWS/9rMyyMCyP+PLpd3e93qFy/
         f0qVM8GcE6B724Hmc5wVVxcVEuXxEJg5HznoSNYeywULncoNtPNm3kRExaEQBoE2QdXD
         v2seWAztcUo1W33GXqelUm+E4r28PtX/YNDdUYuEKIyw7YXG8tYH6cPRJH33sVXsi0B8
         nmt0eW6btu4W5cFVhot1Sk0LJWLgfENbLpJp9REnWcoTK980tkFLllWPFb9FUzKxlvB+
         f/J/YTodBvNDFsWXbmGGnGli+gy9xO4OkaBYIVlthoDArCcV6hlXieeMkvTxQsq/XmKU
         a+3Q==
X-Forwarded-Encrypted: i=1; AL+hErHToLkFwUfjXZVnKUr9CMiS5CAhZQScED+JRDQc7sw0BtCAg7BjwAOk0Bi1AYxiX+4JtsWR2ktFN2dGNiPfo80=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qOxvnYrZ6uW/AcHgb6T+69rnsS2I0r1UxvWkoHdHddMADMiPZ
	zRnPLNjrhI7Hx3Jd05XpmOL9P4rAUd1G8ir3DGXE7jUujnHY1rVHCJRntcX0zwBBFY1xDU5G7LW
	rrd0LOZLW1kc3W+wyVu1LiPd4MmyE8yw=
X-Gm-Gg: AZFdTZeEbSA10ZjbAaUEUbpmh8W+gVOrCUuWYC8neZ8HQK9yffVg4U7zzoUiwTp+6Gr
	S2rtyKAVKHroEzTGBusou+ixS09chz2dWdV4n6Eb+4P/PmPrCHhgkyuTCKd8hdyacSxjrpZ8JBm
	plREzRXLKcjLbNAm8lXDhtbAvNtVi27Dt88WrzpRNAMuXwSr1y5tjk8/Dt89mEXC6WdY1ijIAQN
	qm28XvvDeO8ATOpoWVGaDDzKQhRDhEWhzm8pZlumgG+LxiUXNmd2zKuiHk/JIOnctFEQf0boGCp
	Q1vlXu3BUUGceeUixrgENKQGsHiRfJ+kbgfRpVtN9QtU9ihQfz18yTn+UOkKJ9p/3RGQa1bKsJu
	gwAgEAmGJfR8qcVIdHWbYP5HZMwQDCSeM9LuwiGkyM6bNFxc6IQSG
X-Received: by 2002:a05:6808:13d2:b0:4ea:fd9:6979 with SMTP id
 5614622812f47-57fc60f2f5cmr19315b6e.3.1796925099154; Thu, 10 Dec 2026
 09:51:39 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Thu, 10 Dec 2026 17:51:27 +0000
X-Gm-Features: Aa3M54qN45U8M4rYnEvqatgOsQp0trh8-484oJ2DYsDJBrhQk0dnT_xMbxMJICA
Message-ID: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com, 
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 5:17=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> 0d97bae9abbe ("netconsole: register one console per target") calls the
> console of a target netcons_<target name>, but only 15 characters of
> that fit and a target made through configfs always has index 0, so
> targets whose names start with the same seven characters all register
> a console with the same name and index. At the moment that only means
> that /proc/consoles can't tell them apart, but with the per-console
> loglevel series [0] applied on top, the second such target fails to get
> its directory in /sys/class/console, and the replay trigger planned for
> netconsole [1] would go by the same names.
>
> Patch 1 gives a new target the lowest index which no other target with
> the same console name has. Two such targets then become, say,
> netcons_target_0 and netcons_target_1, and a target with a short name
> like foo is still netcons_foo0.

This looks like a lot of machinery just to name the console of a target,
and I wonder if we need the target name in the console name at all.

There is already a mismatch between the two: a console name is capped
at 15 characters while a target name is not, so the console name can
only ever carry a truncated hint of the target.

What if console names were a fixed prefix plus an ID instead? A single
IDA shared by all netconsole targets, configfs and cmdline alike, would
give us netcons_0, netcons_1, and so on. They would be unique by
construction, with no need to walk the target lists or take extra locks
when a target is created.

The target name would then stay a configfs concept and not leak into
the console and printk side. If users need to map a target to its
console, we could expose the ID, or the full console name, as a
read-only attribute in the target directory.

Gustavo
