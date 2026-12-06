Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595459;
	b=ZXMRifU/xyoA4tzLRUN1VCbYaxEB0I6C2N5MIvb15a1N+FxDQf575sIYeJer5NVNo94b
	 HmNHx1qahwksDpK2I//ZZZxB/ZhRWLBAVvSNRtbhab+75sUJYS3ACC58HSMmVVXfBGOMq
	 X2uUt5dGZWQXN/RKTe6TMUcXAjIWfo7JqBLVwqQMtoQjDmpsUHq2UODkLEGVb8COd3lfM
	 cx9peNIPYNc1uusgVXuXO2U+k7Bdl6jsTZ0lYKnw9tI72vogGYMYtDu/FGZbyPVp3xz3I
	 L43nS3kLRqVUpVNMRWzQrs8I/3zwTjrpSAzUZLcsseNMJtrhQSPUiuJuvQG3rIPBeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
	b=uV+vxXVRGnv1DYap+MWmaihybnCFtjMawRErM5idMQTVqfz0oDwDrWzeH/VPyg43DO9C
	 gaQn5Y1HS2EsVd+VsTBdhSNGDBzl/+zF8/LfI9+NoZWMce/sMZx1uHUi+cnO6x4huFwxG
	 JyEto2MIzTJ2g0SS1EaAyBiWdX1Q7aVQThEU+rKN5eHZB7+SUAJwz3MhtqLcRK5LxAZ3a
	 /fXM6Uf1dqOEDYSYUIEoqcPrFL3CKIT/wHXOfqwvJoPsK+jM0CD9lK+vDskIFW+awjgkH
	 ihjBFdwXmOJWu52zzZLSUfQ/c0cajRNa7Cogg680X/6MTv3i0TlZEuGTiqbVCmoawxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lNzjAKGt;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9997E606A324
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 22:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9997E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lNzjAKGt
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b536ef1456so4148507b3.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 14:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595458; x=1797200258; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=lNzjAKGto25XNWn8qIyR2RzVMS22MZJLDr+2qbZAbnegxgrE06ZEzIFz8i8PgqpZ0Q
         jR8PctAoR3OfYMkrzqUfjhic9Z7H8chhFuaeWh/Rz+zLlzeoAVtJ48J6MOS1wXY0Mpvc
         XpiqUcQ/Kr/YtBOsXjMV5WvFlgirNJB474lHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595458; x=1797200258;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=2mWigcUzpL5SjxzXrydav/LBrXVr/OhkkgWGeGo90zgvpE3RaJHDzrLHVwz8B5n3VL
         5seBxHjn3peONTBoOOEv5LWZId2hok+rNuSeBclqpZt7T2aWA6v60EH+s9gxjno3kyiY
         JShXdWrgZ27bTwXpO4jfQ8RaDxouyawjyTsIC4Cvp722c2HiMJ2R255iySSRjqih/Ir0
         BfXg+BI6AbkQOgUUb+AKFs+lUuB7i/0DXI0hW0/aw/qL0s1aSO2Nb/EsBzss6LcXYQD5
         QaVHnmuqDHixxdcvGp4xYw4FjYADkz4QZ25GLZLl/dTKt5twYC6rP2uiex7RwgHJUfma
         Hv8w==
X-Forwarded-Encrypted: i=1; AL+hErGqQLcF6bL+qHK4AUEuXZhqG6nHFg818UnOzKMuF1OLAjO6dzXqXOmXsmlLRtM6Gs2VYchH+oerrZdatUZdDto=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFP/apChUmzKatu6CHd/VEkYVLGVJ8x0t9YLme3rKEHseTVcbZ
	qc57G1JdDXKh2jHmC4K9sFGfRQVU/WtXWgkj7XWeakUkMDLUXJKSV52tAsb4qo6tiTI=
X-Gm-Gg: AZFdTZe/7lHCxXS9d9b/cEsS+JEBvSuEw/ouTRMFT6bg9moPToULQT7196DD3j08kKe
	+v/aOlfn8P1zJCYVzs6OSG7+biELqVmMalQg1WnkZUIjhX0Qm2iwYPWuwdwycuC1xSb88iAJQK9
	BY1KcdhyZipMkbiYwcOffnTRZGYwvyicwkE1EeuqKx+1V8ZcsUOkBTr7dTivQzryqUj63FqODjr
	mhOGd7GttzSNr5hCkvBfcDQodiFqF+RoanbLJ/4NjotVQwX8/sgX1oRsC1sglY+cCR+Ju8HMQxZ
	3zc7R7lt6aYwOO2ef2RljVJUff+H6RnNK+VYg3RcErGS3+4w4L4bsdPRzGC1sgQRUfyfOoVTdmI
	8eA5TTiEziggiMgYYYg5yYHvWTHrlu5eXaqFG9gZh9Ewgtm/UVnfMD0rTU/hKjtr5aCMBOt9UFs
	WDxW2Xwn9MBsPi9RpJtn7uRyQYuhacCc+nav8oR9K/diJ4g59elExWcJCASsXnk5Q6YF0ux1nMD
	N5pRVAsEA471CFwyIRloTnt+OAotiEtiZ+LuQY9U7A6etRn/D+Gdlqot9zjXJ6XToyXIBk2t6EU
	49f2pS5JPPwjLQR+KwxSrNYbLPbd3eQHZfCCFc9XDOkM2b2oVbkQJSUNELeSauKcCPcfmSY9OX/
	ltOZ5Bgh2NKXPTYkMig5gh9+mlpXJpM/osyDTEIMbezQiptDJGMQqBhSifAWCSfxdzHsURx1aqj
	2+qaKLWYTlYks1teHfr0e/mijh6h5ShGmy+0PHI87k8HaVPARqsJ37ZktV0Q7xHDUyQLNtrogQk
	DqQUyWPcGhr2Qgck915H1OvrjaT8ZxtGBOQchyoVYgc
X-Received: by 2002:a05:690c:584:b0:8b5:5b0b:9061 with SMTP id 00721157ae682-8b660df4564mr33569107b3.98.1796595457641;
        Sun, 06 Dec 2026 14:17:37 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm36666957b3.44.2026.12.06.14.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:36 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:35 -0800
Message-ID: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] netconsole: give the console of each target a unique
	name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

0d97bae9abbe ("netconsole: register one console per target") calls the
console of a target netcons_<target name>, but only 15 characters of
that fit and a target made through configfs always has index 0, so
targets whose names start with the same seven characters all register
a console with the same name and index. At the moment that only means
that /proc/consoles can't tell them apart, but with the per-console
loglevel series [0] applied on top, the second such target fails to get
its directory in /sys/class/console, and the replay trigger planned for
netconsole [1] would go by the same names.

Patch 1 gives a new target the lowest index which no other target with
the same console name has. Two such targets then become, say,
netcons_target_0 and netcons_target_1, and a target with a short name
like foo is still netcons_foo0.

Patch 2 adds a selftest which creates two such targets and checks that
/proc/consoles lists a different console for each, since no test looks
at the console names so far.

Breno, 0d97bae9abbe says that names can collide, so you may well have
your own plans for this already. Patch 1 keeps the names you chose and
only uses the index to tell them apart, but please do tell me if you'd
rather go about it another way.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (2):
  netconsole: give the console of each target a unique name
  selftests: netconsole: check that targets get distinct console names

 drivers/net/netconsole.c                      | 65 ++++++++++++++++-
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 3 files changed, 134 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1

