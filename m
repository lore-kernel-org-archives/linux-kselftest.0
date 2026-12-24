Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087665;
	b=wID0gaEdr0KGpyygm+IoGyAFMbim4MNdEVJiNdC0XiCgoXOnaKEq+hEvjddSV4yojvu7
	 7MuwmTcMjGnFkWluWeQkLW5ej0GeYcdPbL8IBxGfwxs7kCjFheVDrwtiKdVlqQiUJfJoI
	 ljwvPL5ebGAJuQaqBoZ6WbNiuTv9tYBO9bN6MddieM1YhvQWgSyeNwz1XinP5UwR4PX8R
	 5O6VoEprT9sTjZOA6LOJO3dc5Gz84cSTCF/7sbBxPUrkKQ1+f4ResTBRNiJ62Dm+/Jsd1
	 3SsKfMysi1eB/Lj/P8ZAhGOP1yoXpbAA3uC6cfwXZT4ZczK9xLgbB7sfWmdsCEhP06Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
	b=Z2h2PGsliobpf6VO8d9oi8+cyo16nua6qSIT6ZirFJLs/Zu/DHgL9svTu+rvlGlrbccV
	 bzrh3SCVGHahZiLoCkwAwMjlcsJM0B672uvBZtiaog3mozOkwYteobf7w1Fa7bzX6/+AN
	 vqYdz3MbvBgs3lOKmQhF14G7ktG2K4yo5MeNI2p8dKXmURUz6c2ITc3IqCqchXu5ViP43
	 MSgt4eak/0MMIyN6qfuEyhTf0twNKy9+0+Am5juH2lc+bavE23LGWuQu+8bRCmpv+7Wl3
	 TzA8TVcdv0QdiMLx8KhclFv6IYBoARbc5ypDNZZOLqaJJxGN/MTrxG6Qqn5JP3s2r8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEk8+Tk8;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9ED606A333
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 04:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9ED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEk8+Tk8
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f761231c6cso157515ad.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 20:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798087664; x=1798692464; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
        b=HEk8+Tk8Dm9Cf2MOh3ur0cX/xbe8kFFt9qCXMx1Op8SvzlnesaFV1wc6FvMJsLEe4R
         L6WdJva3i9zAIRCC92n07za37vVjSN/9WQxPgwqQEkrwIGSNb/mm7hScFpg607duXE36
         F9yciLyGHdUtw/3C/9f8ZnFKmwLkTG6qDSPp9NFWnPGpOhzR0ji+9+bRg7/WVUAixiO1
         T4tHD7WffysUpxRtHswdM+x4wkSupNJj9UHbCKKGC6Afaw8RtNv1Vlf3/WOGUpJn13Iw
         Fsv1fnhQLGvTVcD7KLpr0XcSB2/3bEtFJ4lrL4uUhwJ47IHV2dEjE+kwWk2i+mvFQNZh
         i3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087664; x=1798692464;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
        b=1zJvFURoQRqC2JK5BBh8agxfF0nv2QqcIr/ABWUArD7zP6nEGCou0va81/V6r8dWhk
         jg68xs+9/hJxZZvtHIRB7FRb1gvmwaz55Yx4ryS7fT2DliSrQLuFNwsYTI0IcyQz7+ld
         aT+SfyDUCw0SDn34G6zc3qNvXj9E3ucvQhYlWNYYSNqp+XEy9YZqtbq0lQwDOFb0slYc
         SlUCtNBlYa8O9Xt6c23HGdyPfGii/bSqU8hL+xjvNn1b/xFxzB1xD0VQj/oo3jP0C8Aw
         PNuARBG+2PuQD7HcafwDH31xG+WWXkSva1torLIAnuadxKG8NpDNnLppT3FUZZBmyNoL
         ebVA==
X-Forwarded-Encrypted: i=1; AL+hErFFOP3EOfCp//XitdXMI0DXfBrnDpDsDx2vxIWZkh4pqd5A5IWmkmLFXvpfg4DUGAI4n/o1Un736m0Sp6FsZTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7R0af4z7vBkGUMnDMH1OZ+KkSXRBYo1rKrf6cGUvc/C8o5Xx1
	rySA8G8mypsqPXW0PG80xG9KEYQ5nL45KszWBw3iu7e7g8f9SYDrEjnxOGba5l7fmg==
X-Gm-Gg: AZFdTZekydRXAGhGYsgomBmIDH7OBhwGg7KIRU09MmlrDWSXwNtdxu7aWTSjRzf45hL
	Vdg4TURApz+ciVnA1PiTkueqSJku8IwnGhz9Rn0JXNxXZnpO10yPmhED1xr6Gc1lJCv+RxGsUZm
	620+4/7VaS/GoWLZeI2UZrPIWBpyT4M/jMGiVkMEJn33CZoDRd6Ya/jADentaGwnuMeH7fLKAhy
	aY/ZZqPCvMhqYygMx5dVY8F5h8Qcc7nEzghahPSzT6YAOhLfW8Qe4vJ2T0Wr+OeHm+wwR8hlLwe
	4yJbutvjC3rwhTTMR5hjbHWb9BhBRE5wa0iK1pTPaxX477NO8CN7ciGmscCokF9XqNpfQm5306Y
	FBDFvO12/7dtHDv3T699ZyZs240FP9jPAnLqWQjjIKBoNYeZrI7ECGRZCle8e8R4UW0C8YhRE7N
	ULV9o5EmHFf64D2QDTPozNNz372ghg8XxVFqfOdwz/JNAlI4vxhZGHWRiQIdNSE3p7i7OvaLqGH
	KTE3eaE6ZK5PpmIpairhzd4jt4GtJEmMqr9TlyyX7GFJRb/VWhxTH/IipLNpxLBNBAkxOU/96JV
	YG7lmX9v9eEdXw3pIz/uwsudN6hDqlvGMxwuAe03PKgqguIM3Gaqs34rplri+hZNjetYav6ZlLa
	G1D6QZNzce+zHNA==
X-Received: by 2002:a17:903:46cb:b0:2f5:96ef:d10 with SMTP id d9443c01a7336-2f767ed84d5mr7258405ad.9.1798087663881;
        Wed, 23 Dec 2026 20:47:43 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm20999536a91.1.2026.12.23.20.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:47:41 -0800 (PST)
Date: Wed, 23 Dec 2026 20:47:39 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 3/4] vfio: selftests: Add procfs helpers for smaps and
 soft-dirty
Message-ID: <20261224044609.GA2503368.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-4-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-4-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:58 +0000, Mina Almasry wrote:
> +		if (sscanf(line, "THPeligible: %u", &eligible) == 1) {
> +			info->thp_eligible = !!eligible;
> +			continue;
> +		}
> +		if (!strncmp(line, "VmFlags:", 8)) {
> [...]
> +			ret = 0;
> +			break;

A missing VmFlags line returns -EINVAL and fails the test, but a missing
THPeligible line is reported as "not eligible" and the test skips. The
kernel always prints both, so can we assert in this function that both
were found? Then the only error left to return is failing to open the
file.

Other than that,

Reviewed-by: Vipin Sharma <vipinsh@google.com>
