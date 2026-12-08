Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688438;
	b=TrXkUbA8SVlNcrd3DdnFV0/xUct+l8ewnOEXNBBwD0juOa7XVvXSuVaEpl/5xSKiKejx
	 Cu9uQa6/NGGdF0Pt/tETTaFWJGMGjk9lUg2F+ONQX0LK4qN8yp4Z2W2buINLVRcl3WoP7
	 xyTMWY5ofU5/4d1PBULqb9f5P1FC6DIkAw2QSUySLmRvH5qYv7wAIr7VoAhiuNKQUqJ2e
	 imkEmuWEzXDfqhzTyDsyHfV9eYC6uTVcAu1YXucfcvXE0W6b9g7q807057A5jwwSFrwwp
	 6reFMqTkFijOmmVtgXYNg4ZLAHWua2qSK9NAnHZizz87tdfyfEw5Dg81AffeO6IW6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
	b=wpOr7yiHwJNI4afWsAheI/NrtgncltNddub+F4s9iML62ESNNxKoAhQhbq/Pkr6p6hS8
	 SpBYDBkeqIUKbyGltjSH4oxNCC77SyUSEpysGZXpdo+G8CF8oh8dwt2A5vGDZGndsQxqa
	 JwxCAMXKLeQH7xO3mK7SLwfm7BhrCSd9gAywwIjd6CWttcWYk2tBuFqP6KibpU/EbGO1S
	 ItkVva7sgUrnxLlUXX/cMdSFOkBhjavGBcnOeHq41MllsulyWeBk/KQrhdnEyoYuB7IGi
	 kVuoQ/5AEgCJaT5gMUhfvFYMZlVwP++QIXscJoN+ZNmrfftT6ypcaqVufcpgXk7ToZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvWVKWcX;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FC7606A333
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 00:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FC7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvWVKWcX
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so3528838eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 16:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688437; x=1797293237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
        b=UvWVKWcXBySabow43lwYBqKTlQNqGFf0AKlBBxjECg78AlFeVPXWPQNh2rvXGkTN7t
         Jj4WY1YABhZd6kWI1sNdTLuz933jwy2OAdqO1bB/RIyTmQBhEojdzvCCKR2ZSbbcubG5
         Ngs9YbW7pGLRChX+HaI1N287RUYQfdnjFCK/JfmtnXKv1iH//m66IONNGFE1mMAc47Rz
         Qyk1LwwrdtKwI8KkEMoIRFceqB8az866feK+PTMoxanHDYkxZJ3XQC8pBnVKI/Gq6f7q
         bhAlwLezlzxQgKvSHsz2i7ymUIQlzezg8DDE+u05fQuBqclh3DRUo62tkrWjYexUnCjL
         omvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688437; x=1797293237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
        b=ghb9b3ybyvHerC3Y9OaEgerzxriF6K7i5bvLa285WRyNZa18ENA3N6QhneXyvA/HDN
         +DAweAhgtWmuWzLVDzIYh6pArPCAt5mqqt1dA6jCh+9k6JsngFqRbmwgAsWm2PXC3n8k
         fKHrQJ/PjSr80dd+P/FTk5V8iAemYtJRtzGjuyBt8q7iKfHwj5J6iQtiOn5gcYu6lZqd
         OcZ8RohV+BqN6t+KYnd7X+Fw+aHsXnuWw6NIQMKDU6lHd5f2AyaVnEEU2R3SqBJdthyx
         zvtrkjKS8rfAtFWRmeYJoSota0mYTAcyvElx8DEYxwc6goHQEw89bmYPr/HCYYzjnNoM
         62qw==
X-Forwarded-Encrypted: i=1; AL+hErE+j35baepo6CRM4eV80PL4vzUMSO9J7XQnM4fxyOZd15D8h1XMjBQ2Vnq+c90V7oRx+ZXCkTKC9AeMZeE1etI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjptbGByr4YB2eZ+Zm6QBo8Be9kMNzXBWkVuw0JH0JBgkl+9uL
	Wo/afMdBglAJXMIM2lxgegkg4cVm7jTyLXQqfWxcphUXXvhqJNj3vHiH
X-Gm-Gg: AZFdTZcQ34J3MPmUf7dMNDJ2dbR1726phGadmQTwolcMgBjil6uQWno0trleAR1Jd6t
	iZhjE+A7Ba7w0L3N40FAwhzem1q2sUexC/HHBRJSaY/NVUP6mLtDAWkYj5yQDZXqn+o2BRxrUS/
	/eRj1WZee3xYqHjEL+pV/xqTrC70b+hJ6S5a3Fl2ihRSpW21HgNSLadYtb4ztpfFWimf1Gd8c3S
	rkLrDecB94yGkm/f1jnPSsFPeBnoeQC6OnX9GiObig764djtFXYYxmbkuy/5ZNoiSfyR+XHMFJU
	Iqmyb4ap9RKfe+nPkjgRFkrYovzfgKdKs+WKceePvAll2M3imVC0pltlp8pAaP266TvnBwzE4mn
	uw9GwLBk/IhjhMd/mPN5SbDRA2Het8F+3WMYcotlQUor7/Mpy6v3+dg4umYMYoouqj5hTS4o+0d
	syc5k96xdUxLLT9sd5ZSG70rVhXWpm4FDpLDn4lwtP/jLySBElZVJGJKCzIrgcCunUyJlozTr4c
	2KxjXYIzYHYWEIwMRY9vwjSZj7N9YFSjgWWmExKy4GWNz+lGHmizPSf5QvmJSCSuDcCoPfKCi3t
	xCslXXS2tGdcvLun8hfmKW2MHXCsWbeQGijVPlGJRs5tVCnFGIHL59lCV8WuykMouR9t0+K7AxV
	n8YthTN1i5kgRftEXdDsSzZoS7l4YGdHrPLqDdp12
X-Received: by 2002:a05:7301:4d0e:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-387521958e9mr11748677eec.15.1796688436834;
        Mon, 07 Dec 2026 16:07:16 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50951376eec.19.2026.12.07.16.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:07:16 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: broonie@kernel.org,
	perex@perex.cz,
	shuah@kernel.org,
	ivan.orlov0322@gmail.com,
	ben.copeland@linaro.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] selftests/alsa: Let the pcmtest test run on kselftest kernels
Date: Tue,  8 Dec 2026 09:07:12 +0900
Message-ID: <20261208000712.1300358-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128065228.3628550-1-sammiee5311@gmail.com>
References: <20261128065228.3628550-1-sammiee5311@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Takashi,

Gentle ping on this series. It has Mark's Reviewed-by. With it, CI
kernels also build CONFIG_SND_SEQ_UMP, so seq-ump-test stops skipping
there.

Best regards,
HyeongJun An
