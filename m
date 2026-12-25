Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183581;
	b=XM5wo3L6CKVnR2tC7HKLFJQdDZYP3A5G1BP/GJZ9zbuVWjO/gisBDbzCWVx1w4DB/BEC
	 smNHQntOiOd3+m4t/ZUkzWffflV1LIs0VQDS8fbpRRo5g3LrlsYj6CmvofOZIsdjW0NZU
	 dpIC60PHgAlSPj7oT/yk6x+eTRA92x5bDnhOWPwn0sfURkQRM1fjZP4C7kDTYNByxysre
	 ERa89F5RKhLtMMCfbNIotAgxIrNSFg6SXSnkiVmIk0VL713nEKzMC7l+hoJsS2AEbVexk
	 7fWZBnjmcMe1eYO7kwn5wm+RyMsuyCSHaWCjGXXkvgJYNjuFgCtYMYQWakDgiXNEzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
	b=gjrnIgV5UB6RjZFsw4Q+dsdKANOKf/277vPpnzG3QWjXnCvKmlD7GRt5ABVgI40fgXFE
	 2a3O9q3N7KwlbObphFMzPhE1Ws6IBvibo2Fy2KnOUPjTz8PTQDZx/LAe5dwErxMgC9Y/K
	 UQW7a4F1HoZareLE/KTAQXVa04Lzx+rQ4kxL7IyTs0wxxlFbZ5MC8HXcK/i94/2DVmIB2
	 oiF4Mh8my9ucH03SZaMyCivovAeSrrjhzivnLhoL0NG0NHJJWsG2AwDGfkx27KmAR+YXu
	 MYA261k5inFGCiz5Qb8zY0W4hxosh8zdUq2vTnL6B39AQaBMueLPyRyig4IlZMipvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlHSzclX;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50517606A326
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 07:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50517606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlHSzclX
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38acbc73b74so3382965eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 23:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183579; x=1798788379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
        b=VlHSzclXKXaiSz83R5yMG9Cnl3j/ORwteNd3kZD/fqjIVDCVp7+5US+8iE0mXk7f7Z
         XvxCwEPJiU4e0YAiuKycOU6mEriK5+TRMT61sH7AyarJ9xyO4N5yzLI9olT5Czzc4Itn
         0JpyDFIvh+xI2P1Om1sKFOXJ9R+LJajBlgeCWUbdvhrA6zjhSa5FKUcsevvLbMkmApI/
         MpCA9aWp7HcNKIETJYrmMT/IeU6/afrxAkVZCt+5Ln6LTbjlKUJ3IJgLoBofkiDTvzf1
         /Td+z1FS4/+qbzXbhxOujIaxt/Tt60fExHhTLZCWU/SKAxGH04b5o25xRe9zRf/61TsF
         cIkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183579; x=1798788379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
        b=HshmVOAhvIglIwMwoaAiOvqgZ4bQb8UeJeYWbgnLVit3MCvzGtA9yp354QCl48EH6f
         zsfpgtc/fILVQAnqgCU90V4hxEDJeiSlwCdgI5lZg/LDhMOtTlIzKHkj9DUTf73GGQtw
         S9Z2EZi8FXayFDoEWZuv9zqL5iFfX9Vj0sHDymlmOQZEBd2XhrLNxRmTDs88ZFrqwmrW
         Nlp+mL0bVQKMw5DPKNVn3ckXAHRj/1Li7rK+S88FLziF25W+1g/HinfzLf7FpVAlQc7c
         BhBVoCYGare4HK8smSfle8lQANvOFnN1iUfJSjfmyIWCxQ43AF8pMv9jKNNx4r1/z6iL
         OifQ==
X-Forwarded-Encrypted: i=1; AL+hErHKHMP4vyVSFVESga04NH6GJeq52v1e6rQpkgB0TIhWqO/rVyepYM231TuudavLPfU+0toaeQmZEj9eIe16otQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2x4E8JmMfUqvtY6BmEiWEvkncQrIRSMZc+ZpbU9ABHZAWhZwJ
	hNbMBqy05Oz/A/QOKvIDct3MdDmfeZ5hcdEnSzByBRTJAxnFYQpIKvz7
X-Gm-Gg: AZFdTZcE+aGq+J3c47uvlLB2jqtgkwChUkIFcd+AenX5ic7zJRdW+G2LpwbsRx7eLk+
	ATt0zHeqkNb8Mtpzgwxnzb1alTIK/CkqlcExbeFUvO8xJkay5erZsbyh6MmMD8jW8n662uESinE
	5+lf3cwH/SZXm9Q3phJJuZNxQfpHErzhArDZhhaN3POi72l9agSl0Cf5+s2XfWYrbfIa6XUqs+D
	hcto6dVSf4jfwtZLqjm878xDICKJyXST8ITzVdczmk/ENj0JC7MxInvWrT5+WxCroDP1yR172xD
	kJXENNoXur0KWc7X4/+ZO1H2jTLKsR/YEW4b1MLwp6UNMlb0OhJxwMLPUrnqUN6VI8Z6C9Hs0S/
	tzUiMMVUc3Qv6VJIbGs1uos7DoTOl+2JirUCZUwqgzwd38bRUpHdA01eYCPSKzBIN489ZcGbFSS
	Gg/136rw62Zv0nWfFBy8V99Qlue1IhV0ql6HM7AkK5M1lAy1Ankr2OG7vs7gNdZEZob+n6HlyWC
	GIKAk8oZgjebnYo2oyttw0sEwFAzQ6vJEwrGKnD8WyYKzdHJzLexUT4cuku0hTV+5bV6bmr1FA3
	3wjetO5u4NPj5cwEstS6QMyT6PumlauN+/dUdkV6NEW17w==
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr12355710eec.7.1798183579336;
        Thu, 24 Dec 2026 23:26:19 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm64490575c88.11.2026.12.24.23.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:26:19 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] tracing/kprobe: Remove stale TODO about module init functions
Date: Fri, 25 Dec 2026 14:26:10 +0700
Message-Id: <20261225072610.243810-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225072610.243810-1-congnt264@gmail.com>
References: <20261225072610.243810-1-congnt264@gmail.com>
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
patch extends kprobe_module.tc to test it. Remove the TODO.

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

