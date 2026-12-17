Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545102;
	b=H1eUflb7ZFRHMr5LhXBgO44CXzooygLLDr7TCaGbPMtoIyuAgECU1EensQoZ4Bb1UV2e
	 n7ZPgLMS/QYe9dnkZj2Wv77Ef5WROO0TtBZDsqIoLdThI1EGfZmrFt3Iix0Q9o95tgqt2
	 K2yzXvomxPMK8KbYBHcx2DQK56rEPVF9WqL+fyoFBUUHzZLR0txQJddzlqtF+hJ6S/yGe
	 ccPKI3te9y3+7ii5o39fKZ+xftnm8bjJxZMvWRIbJETqGrKUdfJISwdi7NYgN9Z3uyef/
	 yfNRRiLDjK8rrGn/hioJAZeE9+SX/lQi1iG5r2Hjqu2VqvcQTmxYd0oXwDB0HKnlE8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
	b=JSyzfpYCx4PwWbkkcRDbdnmCDL1HGf8FWt3OII9ovbU9Ah5tGmFZG9E6ia1GvUBcalBQ
	 3VNN8Y7a0REBIsWsgWsQLIQJOq2KygWizrs91TlY5b9wjLztD/nEmMBRQG5FCrpjyg5ey
	 O72VEV+bC1G+7aYqJYikFJpO9zwK0xhVYQIRa2vyd2G9+NZc6JUQvzgb8+bgtIgDyXl+M
	 sWSRlNL9mcA28l6YIVsQ9fEgFHgKrTtuFzV3Sw3h4vCnxLVhig/fBl7aw4QA+/kTSL4fM
	 MHzDNArcSJg5n+iuLqk55iwG4TCqnlqhh1xFidIB0dMG7bjq5rl5/o9yLrO72I/1/dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Z/z+btr6";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA49B606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA49B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z/z+btr6
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1ded16011so738037a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 14:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797545101; x=1798149901; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=Z/z+btr62D60nC42d6Pd90hXDHXhNIbBPn4HOnbItUrrnYC3aSokue3v6rCAdp4Jmc
         olG3GjGXkKepgKsbmcfqsIyyKkdz/VgIYdvrF8D1EKhSrCNml3I/hjkgh4EsmSY5LB1g
         NF7oSRq17b99ddKjVNo/QGpudAPVV9CIITdBpAPMCbid9nKMpKCu64E24gwVC7yIkBGY
         Cv07HrvN30rzoBZuecCxHxknU/KefwP+Yqnn/JSJToz4k0KkZoIBTywPANCGAAAjIDbt
         /ikZDfx1DWBpcgEh5YKV57FS1qUVe0jycE0KQHFaMXYgDO/aH8ey/OA7HfBVFzH5BON0
         PGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545101; x=1798149901;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=l10NRCaGPt9HqE8ZUFYovo2B9ELnhcXe2YmETInB028KkRz6yctUjoydcJg8qFDD3C
         5i0co+hAGIgcDAh4uRBsiu8G1+A9jKvhoHvffQ1qbP4UC9QWNziLPHiyaT991GppkIs2
         KvDp1XoxPm/bEsbegvAgu8EXAT5P2/phdzZxHYwvMVAunPGjrWkUG2uLFHxR2dkgy2a1
         4stwrnp7PQHhXUE4SJ87O2rqiy/GXt/TXqgHKba4HIsjdGc0vRbrjFJoTQznUk/LobXB
         apf5Unq7Ajugrhv4xymipyq2FTSAJO1yGrjyYE3MxdKLvY7YT8chommXycs6qGDWWdEE
         fUzg==
X-Forwarded-Encrypted: i=1; AL+hErFZm7rQnJQvhB4Od+oVMJUsZq/w26oLkpZiEknhrub0GcWkLMS1iXDJ5BAP2QnKZArXW/lTPyybhx0RKGThIEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsU8FVhQXWm5YlVXIQlJxypzZnu+xMx12CyeO3pZ0h1MRMgyE/
	Qna1lubztALQQAi2wo0zpyABe36DICtOZcVCICTwZEFe67QFjb4F693IHHsaUVOvOA==
X-Gm-Gg: AZFdTZd+9zJZdEnwzqhly7n2B7G6vwAKjUnK9vfHqyjbGFjMeMd37oDybZ8hEH1lNJv
	xDbZEwQSc6N8ADhRF882Ui0byNKqT4HO0vaqBVLF7sXUv3zc58LefuElOsh86yHMhu0XX5r6Kz+
	wPsjxSJ95/YMbeXtHSRXYDmJ6dndsT3NkJXYnw66tGiMDp7CkeICa1TtxxVxcBm0HcFW/f5gfr8
	dEUfflkPtiMFIrzk+BxL8839mFD1VYXqFvmiyWCHa3/9KT6KL6bFYlnVCoSC6t3WIY15hzNGoG6
	ButDzREZMU3ghr9K7rnlXmf7Hw2BwkxsX1WLmwCpyUk7/JU9exm2lBl5zGmOqxIBXtkXDPnTBpU
	808sZ3iEbwFort+e82nB65D3LEIq6Zg84LbiVCuEYU/YOaOXvfTYAE6hZsf9O+FVXJrj0Gz4BLA
	TiVhjLuz3C2OLP/HA+xfz834fDa1v1NFajDtUxtMX4FJgST7ak5XadaT9H0pxc6EUlhfp0R4912
	kWC79Z7SxQeamlvA63tdxjcehOBw6zCzHPcThFWJPOj+ao6iqHWcvKHLs27qPfq2FEYrMFFevao
	evCelOzXqgtqDoHZUpSJXHcpw+eXvbCM64ykRHS4q3x6ZhJndB0wlfxMU5KcB1NRnI++iWZctR9
	n6oyJDhKUkNHdmlF5eYlVBOGXkIDuUC8BYwDI
X-Received: by 2002:a05:6a21:8b0b:b0:3e2:5d77:4bf3 with SMTP id adf61e73a8af0-429e301af8dmr3451732637.0.1797545100796;
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
Received: from localhost (192.150.203.35.bc.googleusercontent.com. [35.203.150.192])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm692360a12.8.2026.12.17.14.04.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 14:04:59 -0800
Message-Id: <DNNCK2PV921P.2YTQQAOX6VEWX@google.com>
Cc: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>
Subject: Re: [PATCH 0/2] vfio: selftests: Add kernel config fragments
From: "David Matlack" <dmatlack@google.com>
To: "Vipin Sharma" <vipinsh@google.com>, "David Matlack"
 <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>, "Shuah Khan"
 <shuah@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
X-Mailer: aerc 0.21.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>

On Mon Dec 14, 2026 at 11:06 AM PST, Vipin Sharma wrote:
> Add kselftest kernel config fragments for VFIO selftests and document
> how to merge them into a kernel .config. Having these fragments in place
> also gives upcoming VFIO selftests with extra Kconfig requirements --
> such as the BAR write-fault test [1] (CONFIG_MEM_SOFT_DIRTY,
> CONFIG_TRANSPARENT_HUGEPAGE) -- a place to declare them so they do not
> silently skip.

> Vipin Sharma (2):
>       vfio: selftests: Add kernel config fragments
>       vfio: selftests: Document kernel configuration fragments

Thanks!

Reviewed-by: David Matlack <dmatlack@google.com>

Some more things we could do to make VFIO selftests easier to run would
be to handle the vfio-pci module parameters, e.g.:

 - Make vfio_pci.disable_denylist writable from userspace.
 - Have setup.sh enable vfio_pci.disable_denylist and
   vfio_pci.enable_sriov automatically, and cleanup.sh restore them back
   to their original values.
