Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308298;
	b=1J53Q5VxkbNowrrlosSZ3GXbtpoTFUXpoAk8EcVJsaZEbzDu7eN9J6BPYH5425bW5j7Z
	 FtC07drmjzelBGl4lvOGAf+qN88Eqpz/+kGjKbX3JIv9jLUC+GAhmEJ/HoqcP8mllnmWs
	 b6qhx9UejkQ8xCYzoI3c2Iz1jl4De63KhWSqqM0Z40FFx5ys3kTXuWt1srK/Mu0gcGiLs
	 GRyI8i1MnV/clSmVE1hCJWoe9zSqB4kxKczpdF5Z0vxa0gpRjatB5/ryIJVf3TRdGSv5Z
	 yu5HcEuxUgDTDvf3v/Sxvhm+rUxAq7h7NFZO96n0pB4QtdtQVx4W0fCp3wPoYcUgq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
	b=4wP6A5OkCHTmap/nGjNCCqd6EAPIpcGKs/ZAjnV5pNF+Z9fGb5t19/pi18cA5pig0t7o
	 lfdWMHWjPjY3XF9rJMMT5lCHTYrf/e8eWb+SfwkQstE8+DlYb4oTpg7k9WoJP/nY1hWM3
	 8M2glc/TBv7Q4EjjfgCmKYRfJNNHzBfKOarnVnKDbZ6ir9N6Jkt9sqZDCfAzAFgl7VYz+
	 tGCMcsHKkQmkgK8gnr+ize7vsn33Ti7ueZgSqRA3ge2EtWa514H0PYYA6SVr3P3KCCc1j
	 UXAybNX1ioAk+zEGobtddRaPgR1GpASh6pU/QJNbQF7OH2z0s83IJRBt2rsQpAgM98Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oK/JPQHL";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0D8606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 04:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oK/JPQHL
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-91b937ecbb4so3549266d6.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 20:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797308297; x=1797913097; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
        b=oK/JPQHLNB3hC5oyYv7mfskuDzp5Hk1A9PPxkca9LFHVdDuACIuGw22pTbqOnjBz6b
         Jiw/dMCHZQATZDA2/8tjpbjiZHLThcQv7jgAKMk6W7+e9FsbSpVtVd40RBDbFpIm8fhd
         4Cz8YAtpds57fz1MYj+0WiTTdj5gzDrEzjNLzoNUTgyzGZ3BwjpT4YjclFj6abD0BXGU
         7TEpgtarpfOTdgbXgxryQlYb4gtMGzk1lcqXYT2M0hwm7sRfHn5+57DBp1TzmtnBeyiE
         9WGrDdX7YdIhu2WDOhtPOBUo0W60Kr8gIyTBEAM91FPvTJul/bahISMbwcc99VfaZxIg
         k0DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308297; x=1797913097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
        b=tZGL/iZuvDWcK/Q0RmLlzZJ7v5qIiKZbMdC523oYZFTJtLDR1Q6OVXECImb0fiXQsZ
         1vDIsXxMKpkFxbqZWH1knk0Ae4Y88ZfxXLQmffw+F4sJZFG8dX1XEFBQfZxdfNykW8tf
         P/JFbwNWjBPoG6cBta9KNV0PciCVbP+QEIDvyd9eUsJpK+yBqtee2xvwfhkhJv3bmDg4
         sw+zuauppWHTH2/32WWE/asqJK6zJT/Q0KutIKXJ97P1xtppyyL/jFmY29BU5zoPyA59
         B4256kz+eSqLntF8PpgqJwgctRFhw0vMBeg6gFXfbBZ9YrD+1T4VB6f9qx4trapVUwFV
         Y7pw==
X-Forwarded-Encrypted: i=1; AL+hErGamqBNfEFLrKSvPbn41f9OyjFS0F/WNzPf157uS7v2v3USn50bCSY7LHnIYrCwEOcjoVmvn7uyEdHfe3iTj/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS7y+eYDXgiI8Bn71repOnCUsniwA+a16l+mP2BMM/Uv/A4Kqa
	tT1niqQHLtaT8IOwJpbMVOiIBE/F5VMKVK+X6/MmU5/UMMuwkJ+eME7u1Vj0PmD8g4APOk0ymuy
	UYPDy9+zI+Q==
X-Received: from qvh11.prod.google.com ([2002:a05:6214:d0b:b0:923:c140:a440])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:328a:b0:921:6595:a2c6
 with SMTP id 6a1803df08f44-92423bdb55cmr16073806d6.21.1797308296597; Mon, 14
 Dec 2026 20:18:16 -0800 (PST)
Date: Mon, 14 Dec 2026 23:18:15 -0500
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796594604.git.chris@chrisdown.name>
Message-ID: <willemb.3797069e8d1fa@google.com>
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
From: Willem de Bruijn <willemb@google.com>
To: Chris Down <chris@chrisdown.name>, Breno Leitao <leitao@debian.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com, 
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="utf-8"

Chris Down wrote:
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
> 
> Patch 2 adds a selftest which creates two such targets and checks that
> /proc/consoles lists a different console for each, since no test looks
> at the console names so far.
> 
> Breno, 0d97bae9abbe says that names can collide, so you may well have
> your own plans for this already. Patch 1 keeps the names you chose and
> only uses the index to tell them apart, but please do tell me if you'd
> rather go about it another way.
> 
> This is based on net-next, since 0d97bae9abbe isn't in mainline yet.
> 
> v2:
> 
> - Find the index in a single pass over the targets, and fail mkdir with
>   -ENOSPC once a console name has no index left (Sashiko)
> - Use Link: tags for the references in patch 1 (Andy)
> 
> v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name
> 
> [0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
> [1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com
> 
> Chris Down (2):
>   netconsole: give the console of each target a unique name
>   selftests: netconsole: check that targets get distinct console names
> 
>  drivers/net/netconsole.c                      | 65 ++++++++++++++++-
>  .../selftests/drivers/net/netconsole/Makefile |  1 +
>  .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
>  3 files changed, 134 insertions(+), 2 deletions(-)
>  create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
> -- 
> 2.56.1
> 

Please address the shellcheck failure in patch 2/2 (SC2154 on ksft_pass
in netcons_console_name.sh), Sashiko's Medium finding in patch 1/2, and
Gustavo's design feedback on Lore in v3 (with an explicit net/net-next
prefix).

pw-bot: cr
