Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272845;
	b=AAN0fGFUGNij96XjGcnXv/J/xqo5QunXcfcEjX7XkZd+ZQaI/15ERP4PKYqre6RMYzRH
	 e30PaundokJqPiSLzjUG8ITlICw/urVjGJBprp8IEWT+qAIcz+TuAChGzupJFE3kLm7mp
	 BbuAIEetLdLUspzt/vrxPcZNjpr5maaHVaQm9+dNkPN60/fTQ/ft3goEkG+pqVw7uPXcO
	 VmSeIzoUqE6F6S6zMVvN4WE6qKnNa8aUBL2sH7Gs16an4/EvW0g0FnJ8oD2un+K6SQI+W
	 e8V1VccakRj0ZEOO/HP1AgllBstWfPkI/cEyUgri4pLLB06srvb3eWt3ilIYGjSM8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
	b=P98BrZ0ohKxV+Fb72W/lj51+TG+BeqWnMqxfoLF9OEbWdaselPs3inVFgcifFIb+qCkX
	 FGst9oEalt61TcC8A3qtyhZxshTZjKCKDS2XXnuUkWr3NYkmJsTXIcrr/bDoocaiNf5Hl
	 6BMAPV4UZMA3yK/Nj1XbVDKa7tiDnEnE0+dWF55EeHkadnKR8LAV8R6XiDDalo85MXD8d
	 xQRHHxhgn2mStMVBUjRT9Xlrtb9B9LbQ5FzxvVj6fnExt4SA1ItWttaVm6RlfpemlMO+i
	 /0UgRXRGeVGNyMDEgb91+CjvikMhWoZtj25lfhSsoIKkE/EmCBAKu4kZ6UV6ftwGxRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCQShNYs;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E22606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCQShNYs
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so28941255ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272844; x=1797877644; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=lCQShNYs4Z+VkjejdtzMv/kc3T3to73hjUHgujhM6c6CDGqKoUE1GTCgm1HdeWCS82
         CaQ+3gucKoy3L4z9WEoe4D9hFbVYhBFyx8nra2L9bwOTt+N+l5Me26uQ7Gl5LjqTjgvy
         jwX93SJgfByQaqi1/7FEgGhSdgUKlwx+Y+ItE+vYBjOpFtgqUpqqQIf4Q1Xb1PUEf37d
         Br86H9AhEBk4T2DBOQDnGLsrIIec6zb3lWaPTKct3m7gE5q4hXCBtnSthUXKBwtU66Nm
         ZMUg5gGcVzm1RH4o0GNdAQPOwzO3LCl6kM6Wvt6ULOpN3NH5MDTsZ1FvHQ+qrzTJ+vo7
         hfZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272844; x=1797877644;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=QXN/marzHUo1IZsA5n6JAakiIbCKeExn3N2D2pIvK2jpKo5lWGKIsaZ2x539FZ1wAe
         idpQNhxBUrT5+rwpOS59iY00QXE05w4F64F6O7zve/CyYBer2Qe6kjAUb3B4GbMeYYOL
         ErAFTMchOMJaY7rB75PQHQFdri0vO7Dbm4iKfSfyzHuyBLWuVz07eYkEB6cTU7Tsy9bJ
         NR2EtQWhfWEALYxG5ljVt4lBBWH3UXlorhv2mIMK0NlfDlCqhDUWVZ5QoBMlk7JE0I2d
         cb8u2iNUVM+OvW/ZdyPLYd4YYPXx3w6FrpUD/VZE+nvkwRxbtPYtk5E7KjBFHfdziAuz
         M8AA==
X-Forwarded-Encrypted: i=1; AL+hErE2kxJlzlCesz8fJ65tKHooMYoT5gP//8j8J0p5/vD2ApB8SUcpGzSZOmwU9u4uXs4/KfAOCFz7sHIAbZHXHxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/diYdnaxk9CixE8fgbth3tSpL6A7eZ6keaPUcNiK0vGhelcR8F
	FeEc0osfGohwZ7c60Bozqn1g/+3241kRtUfV/UOmMtcx9++h9i85uPMC
X-Gm-Gg: AZFdTZfg4ry7qi1hzHoYRhNZfb6VTXlf0dNCwqZwfGAlFWhLNvfmXR5Ldlghyd9TTEr
	lxbpxk+tgLbGI7edPwe9I+SK9H806sDG9SzaTD0B2MP0TM26qKoOmO41GpNIYhsDAHBB/tv7mmW
	nasnUMP9Jag+cUoLr/dIp+EAqeMMx1XaZaV/pkxI+Ypab+NrWIX/MmtdK9U3cNWitU8WVgRERkO
	t5607I6T8d1bFVCZqjlTVmdtKK/ljtWCRzvaH+0hgFIUf8JJuwl7Z97V5XZQA9cQoudCC3abBQA
	Ocrgk1rTQpp7ZnbzvIu0oGis6P1YiqhgEesjjDrNAtva+tW9DNKx+74ohoLdYQdHOge8B1YREIE
	67MAcJQd+jMNKupCfhnpa2dPzCOZEn0hkcvG7+rP/qys+QSyDznKCiddvvzrTmnm7lyx9PeE6nP
	vY2wlaMTH0tDxmtR/7NlhscGjAvQ+978sgx48O67fPJcZnkt7ft2qvAtfwKS4o+oLHSFCcM9s8e
	xxMha15WQSdATwemWQuk8hSiOH5zs/3z+8KPzsLFefNe75+VTWfI7ys/3JImiMZ01JeU/DfRzOI
	Jj1kpJNrHVQ0Bm769yMxbZO16l4b+cRUoIFR3sSnFp2uz6SUV4vTtzEADODO7pZeYTVV7mrtnPo
	CsZbBiRvYGBOiN8kkWOjFwgsVLHMtSFIozIjsry71sdKq904ueDN1p0pnbGtXrshfVewFrVWV8p
	Mkskc9y6o=
X-Received: by 2002:a05:6a20:431c:b0:41d:bb2:654 with SMTP id adf61e73a8af0-4234181518amr6165535637.43.1797272844141;
        Mon, 14 Dec 2026 10:27:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] mm/damon/core: apply damos core filter in
 __damos_valid_target()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156930.101.11108558616599302603.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-3-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:34 -0800 SJ Park wrote:

> Handle core filters and damos_access_pattern together in the central
> region selection function, __damos_valid_target().

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
