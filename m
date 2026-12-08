Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730372;
	b=bIGDVGQYhpAA8OA7ZMeJFBwUZrSvcUOFfFEmmwwUd4QeHbyWC6KOaHR9HS/l0vMzURHY
	 1fwGOFWVEKdmEv99P8qH1RAGWQG2PSekVCYscN25DruY0SRGX9j/iV0fk3cwrK2FLALwW
	 z+47ZUeL/ItDNQnyQ5x3tmDuuBUVvcYOsaGDXzTG/CPCiNj4eT1vWFHYmtaBLJ6StVmx0
	 OcZFfwlXrek2rrfEqtQD1b0jqQt3lBDcUMoiAwYF4DpQzV0m0d5s8/f+hyMkMutj44g13
	 iBG59f3ggLcAx1rkZNEx/WRt2hGAvq4Wkb3J1HuaxqiZqSUenXF7MYAWoYGFSVVpsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
	b=DnANwnT1T1JvHiMyFtalBHHtx98ijpzgSdg8AgC6o/Tx44kwahhuZ05abRSyjBWZ5K3P
	 PD74kjesBOA2LDVC4t13sxQHrnnSLQeqx/2IwSjvddSqYdIpYaDQXzEik/hE4EVxX9/5W
	 LsOIjeRQLeDAq26xiJ/JNU2WY2YL8tFfVRLZl6LO2i8RMRja0W+gvukaN8ejxa1pKa2WF
	 OAKK4L14qSRBzcT1+pafDRIvwTJUehek5buX3fkoTfrsJyLSTnLItKah0F6oUXtx2zCGZ
	 EygZ/A5b+8+a8j0kJhTKfPDaMT5ZRYnD1evMJ6HWWFlfGWdO17h5FqkyumAJgbfpYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC646606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 11:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC646606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso561606a91.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 03:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730371; x=1797335171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=yaP86hHrxew8CMBwH0wH6f80/O5+CuudkmThoY8LI5JwihfHQUueGuKc0bHxCElxqX
         13HXz5eiAQOiWYaDVedtbtXf7suqUAvjt5OXIEVvMjye2Tq+PYz4fUxWFzTA2aLFMI09
         Nh8/CbbjiQnQ1vaLXhJxGj0RkGyLq+SkLjX7mJvaIpjQb2Spcfo3rshsIwyBM1WYdimN
         m7B/D8Wlhf6dzpWDRB9jOnQCeVeDhLWjLZgHJBTFBAlOUFY8hFme7YTUr0BoZqHZglah
         YkookxsakY469kZb3yhgNgby6rQkHEF4CU3r2eZ5TtenmR6SpLmhFKxhEBkcjYFpq8lx
         Fzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730371; x=1797335171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=MyURuxkm6xvdl11abIFT+lhuQjcznT1oWKNh+nPrBC1SnglF9oIPxHl4v5nB7vg/bx
         CpFdDw+9L0/gpz/8tlMCOmorOh8R+bPiA8v3vYiu/nLRsCT8gFkX7Y16glVSXOPeQJHh
         Ah/iQZEY0TetqtPzxqUl844xnda6HqtwP3Om8b8Ptox2//zSg9m1MZ9ot2BJd96fqMj/
         SDDY26j9lPZ9JCxzvFLrpfv57G94alzBLUBCQkWoO8kXxIRKjVX23zs8tMWQNfPtx4Z7
         dEMWv58Ytys074iZQw6/Wf3o/R2EeFiOohA72PI7Vq4kip0Xoy8xDI5iEtbaCNRLEuR0
         YGBw==
X-Forwarded-Encrypted: i=1; AL+hErH93ZQDYqYOi469bS7N2QVVJIOYRKYdIMm8x4Ug9rcsUjJ3drxqHuSmp7Yy3itX7oXmNjkJZ+VwuYOt2/M5k8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH4xIleL86Dfo/k3wKS4F1je4NKOch64pzb4h6T3BRWqTacWyL
	8RXcc90MEMvPZHApGqDtF8e5fLYeiSSz4v0mX8SV6Ew7TSs6ADUnb35ibVInqJUw
X-Gm-Gg: AZFdTZfwYSKabMfq952/st7+DerQzvCvJyPi9ky7PHMv7oh8c1s2uGSWwt+gHqfreuk
	5jg6JJT+9MKy80INyOtaV1aJ1HrVb8mlqM9SQJeozxeXUdeatOpuDD0UiQ1kcBn3FJeB1a1lLZA
	g2ooTfgGziy/2qK+tiUkmlma8eMS4TaXoj8F3HhT++J0JUYsGc42vTHTz3AwWk//BaPHWc3cKp1
	B3UtzOMdWvVUE+JddhLBxG9NV98lOfG5dXHturlyJhcXk94S3/fmLsSA5xuYYjEnAvn0ti14E6B
	1FYmBE5SipixP+333v5l/Nuqo3VSXHx8mdA9OdhasNqIFRlySASUUoU3X917+ZNQNrJ7cXEBqwP
	k4kW3o9Ye3jSZGbI9AcZbVCc/H3Ww9CqMzi3Xyq/NkwP1W3mNA9renRnQmOltA9HYxPEeTfKYGo
	fcnvdknHD7akjqO+qSXEAyfzwtELkZy6QAWvatMzJUfw5ZQOupOIeVuRgfKJyCuu9xDM1hIqrVr
	z8HkeE46R61NOkfSEK19S7RZ1gyFhaQBiA6u3Jfy0YACuso5Zs/0wM7lGg3xjkBGxiAp7oSsafi
	ezg/50BnhdaKL96arGP0CLm8X3nJCEM57nHJp4LTAplSl9C+9cdhQVEgDEOgQ/fVijFBkww=
X-Received: by 2002:a17:90b:5868:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b84bd6c293mr1531941a91.33.1796730371209;
        Tue, 08 Dec 2026 03:46:11 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:10 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 5/5] selftests/ftrace: Add a stackmap basic functionality test
Date: Tue,  8 Dec 2026 19:45:21 +0800
Message-Id: <20261208114521.1085474-3-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255806@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-6-lipengfei28@xiaomi.com> <sashiko-outbox-255806@kernel.org>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 05:33:48 +0000, sashiko-bot@kernel.org wrote:
> Can the state D poll catch free_pid inside synchronize_rcu() rather than
> wait_event_killable(), allowing a silent false pass?

Right, I'll check the state again after records() reads 0, before
closing the reader.

The other points are right too, and I'll fix them in the next version:
add CONFIG_FTRACE_STACKMAP=y to the config fragment, close fd 3 without
redirecting stderr in cleanup(), guard the awk on /proc/$free_pid/status,
replace the fractional sleeps, and reap the worker before the final
equality checks.

-- Pengfei
