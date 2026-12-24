Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119341;
	b=VVojT32N02BFbjyKvO9H8bSmD1nUF4eeq6rsYmEXqdKaTQvdo6vICQU6YJk2tRNuXkBV
	 o1EIgYJCyU1Bn52rHC/wnWnf6EzZPGZGf0MzfdNd9bbnnyJ+jENbrDmKEH2ySIvmT8XWg
	 +Aaa1uWtg/v03TaR6WoDObL+OPp+wtYRqm4tSO/ucZ7ykw2G2W5Gk9/HlIUFqmmXfdT3d
	 lTdOXWxzbNj3hQx8LpFsoSYIkbNEfiDkoSTqAEDGWL7doa2UWpP7hn1/0DmLKuIHguMIS
	 g8omu4BS4RFN7ipyeFSr6tLT1KYzlSrIBNMzt5y6U/bARKhqto6CPC/54FaDEUFtB8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
	b=5ShlhZf/q0tQyuBpkUDic5EYFNemkIODBGDrus3QJY/o5VpwII0aNfYkaF/1KWpYkIcS
	 Myv2MebOfYqlX1dRCA3IXwAUK7LxFjymVeCgHZS97nxLYZacGUTl91imdBBjT9DNJSRMV
	 ukcIg6KN5oMu4Tr8+9hvkaMcX83ofX0JMiQje48V7qLSQKfjqEphQboYHprCDuakuvoOT
	 0sZVFeLxhwlksdNmoW6fyeUfCalHsOeAY/PmNn6Hd9VD38SJbjrpHcHrghUYI1xqaRRv4
	 uY1bSglHfLVzGRKiMzsfXw8zedsxABljcsE2LmBndVJ/iat5qtu+1iC7XL0wQuWBACg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="00/SCY++";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F5D606A322
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 13:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00/SCY++
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1801241c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 05:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119340; x=1798724140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
        b=00/SCY++PtGk3pbhwDSBHrFEVpINJFQFKnatVDgonJf9zwjpkwuG8uCQxoGP9yWn39
         Tq/gafmdHr0bxxxUj1DXgGqaho6qUCRohURPhw+BaKvZqudBVRajMWC+r2HsImFa2cqC
         +/XRw5ffx03CLMDSiP6fvElzmi59RxlcUyHY9oHvdJRtV99nqlUQJfNs9m+LQ+ZdKnl1
         nO5B7tqbz3OUdPWnwzs+1Fe3D8pEXFQdYxYOfVqpKcUVRxSpHJD8TDfucY4s5RRsOUm6
         knDu9fLzxpkkjdlhr2nOaIZupgqZ9aSjcp17Y+i8eIaQJ28fhUVu2OvmAWFX8CXrbD9V
         mTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119340; x=1798724140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
        b=d0fvu+kzzTlXr7pwaJSjeqhn5epAsV74kkbYfQo58x5FqvJgAbq0powiihldthtHzg
         c6fFjkY+6/+XoeC9mSPFQbNH9m3QmtS2Iz3unfTqgg6IuTxYVN5+kstIJ77Oj98F6wOC
         vPMXoAddomFsAyYnezDxcF+51QUdEGukiS6ny7MzPjlSBp7DRQSkXVvVIexrvxFKdiXZ
         klRPehTIBBqF4UBH1dqGcj2Ub8zaZ6PcmCgh+SZwtO60szkzVX4fBL88l8ebSPxrO1GQ
         GZjamMTBy0ef3dRbrCAEioPWm7K7zJoQtMcWjup2IvQK+RwrTnny1/v4BCy3+FFhLCf0
         rPtA==
X-Forwarded-Encrypted: i=1; AL+hErFPaOXaER3tKHX48a6Ut/eW34as2QANIeeihhUvPwd1+FwrgWIR2hAlTSsWVye3KPfs7YoW/VzpMWbtJxrF6RE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuFqtCxuETI2YLrGcY1uBXyOCcxwqbEXK3dvuG+e3m3PmZc5cH
	lO7dnzEBhe6ZY/rYIJPuwrrSI+OUxFZSLSR8g8Kp3IZXZPJjoFjHUygC
X-Gm-Gg: AZFdTZdptAe4GPy6aFUWVhyPP0HKIPu3casPGQtmKykz1YkE1QniOd8DTQ4mvrPvSCl
	jfQcfE05l8agBmLjMtPKPy9dcq5DaKMWJv1nVLjrmC01y1hl3tOGc3kO8XQGE0+PToR2xZ1LhYG
	jrG5097DfYRvRd6fWr1QVnn6l31jV3F1BmtRTtYWi0dRplYUZfPTHacdMwbnj2UY4N+5JB6J3t2
	tvErV5GctCXx8qQN3EsF25iuXfgufToX5oKtFo+ztGgC1enSWtHFg0wleOZxFNPKQnKZNBr5p/W
	BRUKOflu9psPXAxoCAn3hL9f98gQzaONJZAZAz3CGNjQN2b8Mpd+8018jsvtRvyl6qMCuxNr0Lf
	mjrr9svhP2DpBwY6n/auHKm2r9UQo9iQ2+Kigiwx7PIhRmLyx8hQXQQybB+fd2L38D63zOqNuny
	TQrf0XMql1b+Dik8Xs97mFL0oyzjevqXA0rEIP+7j+/n5VjCy/ZiloXVih5IXUGeGNLirYM5MYW
	KsN2olIFapejkq02smblITHG043WpgY8LFiMd0YrG4LPix9KP9KSRchQCFcnDZZCfAN94qH6W/c
	MFHsnLUZkLgQi9jGbW1xsE8XVpgj1/eXSRFdxxoAp3rrhA==
X-Received: by 2002:a05:701a:cb94:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1c9b7f9cef6mr8404271c88.12.1798119339877;
        Thu, 24 Dec 2026 05:35:39 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm48603738c88.12.2026.12.24.05.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:35:39 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tracing/kprobe: Remove stale TODO about module init functions
Date: Thu, 24 Dec 2026 20:35:30 +0700
Message-Id: <20261224133530.1386156-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224133530.1386156-1-congnt264@gmail.com>
References: <20261224133530.1386156-1-congnt264@gmail.com>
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

A kprobe event on a module __init function already works. The module
notifier registers the probe at MODULE_STATE_COMING, when
check_kprobe_address_safe() still accepts the init text. The previous
patch adds a selftest for it. Remove the TODO.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace_kprobe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index da80ccd0182a..708082050b15 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -972,7 +972,6 @@ static int trace_kprobe_create_internal(int argc, const char *argv[],
 			}
 		}
 
-		/* TODO: support .init module functions */
 		ret = traceprobe_split_symbol_offset(symbol, &offset);
 		if (ret || offset < 0 || offset > UINT_MAX) {
 			trace_probe_log_err(0, BAD_PROBE_ADDR);
-- 
2.25.1

