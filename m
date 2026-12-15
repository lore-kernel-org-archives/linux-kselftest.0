Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342351;
	b=nHUz0jHasdiRdGSibUs5jHpDi/F18K4y569ux0oWgFVSEXUK4ypOOqYItaQls64uMhSr
	 R2HjN6KdAuf0z2NFCsau1hO3TnFG3duxDOd/Dpv7kI7M0MkcPArCkK0/pk229OU9RgVOW
	 wGF+avhSBHHNlB13aczhXUhlhD8YRPNz08fNZb2gil8BDH5XWclWrlLevZVNlVztG5TRb
	 5uwU5A2y+fesUK0dmMetNXmAQyyr58WUbvlxqyWAC1CZQjLUo6q4XuS3f0Gac1IK9vP4I
	 34nTCqio+key0MUDULPYvFh3l/5T1RM11po/rmcGWWrhyq6Nw1XGpK4ZUR8sfcJO7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
	b=a6UOrMOOSIpxD3A5J7FPu08NS0IASsdtygZYu5KNr36nwHw9FcmZUWsA6N7nlA/WaRRg
	 tObXZtmv8lDDSkoGa2KhgC2+iutFwRnNO20S8xo1/+W7M3dg7gHktusyoSuRFDTrZNPn8
	 3Q5z7hjwyfDfkm06wAPPvxN0PY/goe91gCrEtgE5TBHeJ86bRN3WxSuoQjgaPTx93gQZL
	 TvzMk4NyI7kHHaD5F9V8PwsVwCctcEG6KsvWjIH53/3Dre6AspNM5Du9yvOqcyQtUzRE/
	 UfpPK+JfunNCj5Gt88PHy2KZgIrQv1dimY/gKbAI/00LlPbeHniBNP+jCPDsBZ98AyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnMpWA16;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948BD606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 13:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnMpWA16
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55fd54d5d91so6441351cf.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 05:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342350; x=1797947150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
        b=BnMpWA162VsOsrt+E89BjimuBgW5xYVztMqJ2b35a5A+QlT4sknn/snqeeAUpHdK2a
         2yYykoN4X4WueYOPqSdYsCN81KzQeFsAOpD82zlDhqeari+67OkI5J8OAp5m1IrfZSqr
         F0z7S/m9zOjYjjqwngoA75gAce3KhxVmL78H3NMlHXcL1p8FXlCoLhyW3AhAAI5B2sqN
         x++CFD1bTbRfpbaPuA5dYL9XLzpfycXeGDMYe4yI/V3OGBrpupn3gNUhLLbx2zYRjhae
         87RoklOP6sLjGJ0LHW0KX39Inb81RzQdZLO0NlE7MTjg4OW/6T3itjl9mXLFPS4nF6PP
         2WTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342350; x=1797947150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
        b=CDkydEonLlAPQgX0f02cohOrUHgFqjCGfLgjUEjR10gefbAIEKJYiw2GqzdqCPO7pC
         LgRPUDvg+SLtrU6/EKgti8mKqkyuVxWn2utvWnyueCvpFZQr0fsTFuYuVNWv2ZnJ/23s
         RJH7i/PtgAdf1RyAt6zdf5DpIwuvNtnHYoAhsfMNG+FITssOlraPPAdbaMpNsg9MF+v8
         atLtePmROeyY88b+bDyacWf7993aE0mG9XRWZpSMEU+7bKxkaZE60gKzv4wDn7huuc5x
         uJU6PM9utG1+fXEzT19Gm2UfJzoyynAfVCcthHLhnoSJi/R5cntwrijOYSRZJ75rT6He
         kH1g==
X-Forwarded-Encrypted: i=1; AL+hErFVsTklpPgpOgWvuNckCCXJ+soIi/DoNVlHHfFtCrqXb3gPJMYcmfGaKHQ46/Ly9JJUy+uUhluiYhejiwlOhlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJVD518qSWWldLGPHIZ14/Tgy4TApp9n1uMGv+D3FuZtFhhALT
	E/Cr06XCcBatWtF2gcq8Nso5JbwaUoU8EUN+iEjrpQAMVnYj/ZzDkBzq
X-Gm-Gg: AZFdTZeb+Vc872culvGWVMGTS357ShHLKkt7zbN6DqUlWQwzskhhdcS3rxtiH+UQ/p6
	Q547UceZ8N1bXz3e89k/Xn53nzChcIqaB9qRTpzI0y5q81UHOpHiJTP6eUFdfXkJVC1LWr8zNGP
	3c2C7bzGSq1r+Kd8tbGUnh8DNxHtnxFQc/TrMYoPEq11VUJOtsKQVNVFkvLrRlj0iuFttJrAEYy
	QDriImOHBNmPUOVHMZjGlSbtSpZc/EH97JppQ14JD71/JeLKO8YEiCCMeLWDlxfBzBhz4kp2uuX
	prf6fO74PX9xjdnzyJvK7eewGS1onAUAhejN5Mj2DSU31DJoOFLD/Q1aOy6J2bJ6IJQNtB1XNBy
	OIfyEtrQ465mZ9nliaOMgJi4m/1sYmQ+ZbL0OQzbbG+8RZPmLv6rYc0uWGXcdHSfxNmAi0Juzy3
	flsnZ6bSr0UvhzFq4q5Nx7vet/rhT+AE/VADhHF+edYvtYdxxKD22xGMVWQJTJuSeNmzHtbwMz1
	vEar5TJYsEEGFwHzpaP3WJTnHzNmdzdYKwngpo7AoakkJyGM9QITU89aYsR9/pKDXH/FiRxWvP1
	s5hGRDHfIualGKkjcK2fI72E/i+FE0umJaJLmhbZvYeWyzxE9DwiaFhIKwc5kj+Y5oKaEZAfW0s
	sECjbLGSBYctKdRMPpBZcvjfzTg==
X-Received: by 2002:ac8:5e0f:0:b0:53e:35dc:9bd7 with SMTP id d75a77b69052e-5602fe0eef4mr36555781cf.61.1797342350276;
        Tue, 15 Dec 2026 05:45:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a03b10sm11017666d6.16.2026.12.15.05.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:45:49 -0800 (PST)
Date: Tue, 15 Dec 2026 16:45:48 +0300
Message-ID: <0781a8252e9e82bac8ba644e6005fc23.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Kalesh Singh <kaleshsingh@google.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Park Tae-sun <ts930@dgu.ac.kr>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when
 userfaultfd is unavailable
In-Reply-To: <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
 <20261102100211.141831-6-sarthak.sharma@arm.com>
 <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
 <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Yes, please add:

Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>

I tested the full 12-patch series on 4ec72f133408 with
CONFIG_USERFAULTFD=n in a 4 GiB guest.

Thanks,
Nikolai
