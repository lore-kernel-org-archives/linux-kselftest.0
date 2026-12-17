Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527510;
	b=0N46QLJP4btZ7e3a7SLCsVWM68gC/WLf/1kxzZw9wETQFXdyyylG6F2y/s+DoQvtigsI
	 stOrT6MqCBcW0wIMCJK8pFof43i61AC4tlD53mO99H6lY2K6tVetXyz5OKSWH2d/FOyCq
	 id1uCzOYq87pXs3V2C+vEui1RPW56xkF7Kf84usqJMICY0lBcveVd0LMApkM+AjW2xIzW
	 yxJCdL26ZGiI78S4XHiNFjoSncHcZKHQ0ZYcVw6urEhZwVYszeJXOskLPyAZhlEbkFtsr
	 ykpkOXTW0t4k0XWwHDAJmi7576Z7EtXbwP6HN9ZtOpFPuQJRLDIIsiQnHdtsTHBA1YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
	b=TTuKIDyuHFfuEi2pSIBRYHQfKZqIXIf/0LiYKHGDpbfBIymSP1lRQRQ4/fKF4VFgUH4D
	 FYMxT9sGAKaBl6KtaqsoTe6qcRDfRaudhEBub+JFgvSXKyOkZvtNMU/K8xvDCsoEjahzr
	 Ni5/U1A/SCkMajhm61q3p2KhyTnpkxpvuy9IoxE4tm0Nw/f+dX46mG/8Su2qbvcE8RHGb
	 4UE9StJB+B8c0xJOWweWIX7ZXzL9wq2T80De5OUU3RmhIyUqZk/nxByJ2s33sFe0bOSLE
	 uGyiYOHNA8AuF5cq2dcf90WBxk4DZtYhoId1o8AnT6Lyn4W4C1EKWSJKtuVMSHxwFnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/epvi+C";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7D860A6F50
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7D860A6F50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/epvi+C
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso666156f8f.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527508; x=1798132308; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
        b=P/epvi+CR6P9sFHrjzxMLFZqE71JUMnqlPwe0NQ7Uz4TWSTZQHEB4a5uLDOy1Tx6HS
         1VOyZxN+NniarwOWBQ43Yddsq/GG99gnxi8b9R6w6sWGK5qKuoIs5mpmE+MyNvr5ipWS
         EXsrbdgxB0E0lnk6rY31XFggELbTGBwHV2FjM6Ck0jQq1RHLXWpKfgZDhw3cp1JHLyyv
         68ROErICVlJRJNZlWXvKr7ekyusEIFvO5LvON1JGtqf5iazqc+aLkeCh4K3l7wWauoeK
         pDfe+niumpg+cKNYppm+LQv099tGrH6JkIm+f5BVxrr/4LKhc/Xat3/+8Ha8EPozG7cJ
         n1XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527508; x=1798132308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
        b=P1TaQNkkPWCuF5Eoi4caM/CwMeSiYyL//JPekt4cTJDJNOwMC+mMUTT9qDM/OCGomC
         nKZkRJxYaqYPE1lnR+CPLys3RjkYRgOWiXIhCj2+TzsKEEz1+N8OaSUh1Hn8meoyIyBY
         fkbltd+Ul6a8wLcPX34Mmme3sfL4klsgaKpClLmMGclF6BzJNnKZCReD/5r1KB+PQ5K9
         SEDtybzcPv9hBeiYG4i5nnkJqTGZS7LTvmSduJsafFrQ3uHE1mw5uE5A+rmpBxlCKRx5
         hJy8tdqANrSM/8WjbegHpS2VxUQqonLP0YdkVfOh2cvG13uETrDh1aXzrpAEQlkgjkCG
         th/Q==
X-Forwarded-Encrypted: i=1; AL+hErGTnNKGTq8Od0kouYOAUPrx/uqqbCh8YLhnyLUKfXtrpXZo9QbG3TYwv9Ux8nFjZbfxVKyW+ahS6CEtCs8fDus=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv9YZ2+FQA+W+kGWMsOn1ozCcw34sIwFo9CEbk2K+nyDglI6r8
	99exMkXV12gmzZshMu+dwK9nG3DSO+gxIre6FbMlBQvPxw4FBK4n1DUA
X-Gm-Gg: AZFdTZdY3PsUXDTruLW8oFAynsvKSf7/7qrwFoI88IMHLok1/ILegdUNFPP8h96y/wB
	Rn/4Wf6ueAXYCFU9NglxphuTtA1JMSTqNXjwp7gT3OER407NX1QjFtspuup826OVOJGvC5IGZut
	LNx/rYoLQUEsDnk0IBd1GHEbLmCPx0Uk+5j2eb4h4p3vMKtf4YAxh8NdUziGX2gLJyCZFx3QjsK
	7l9lvdn4gxmnqeDRwsvsNAQAZY0b+Sa6Zt6yGSA/soFTW2wHA7oEe2Bs/DNLBBbTZo04ndtCNxz
	ROARLY6FlxTvv1xJbNA8gSDSzBlPzKSKYlscWCWJRv311hjDaWsK4aYdznABqGt5HNbkb+pxipF
	N2MviDMEzkaaPF00tQC/225LR3vKlE80Nb5enbqPpuQqpyL5r8ldR8o8E06NljIkaJwOpEfFg1u
	fnDaxgjtFLFPaRRKCCEf9iGVc8BqRGwOow3YaeZJrPfRZMu2o8ElEUHCtPcAAX694UD1O0wKmZu
	EsB+a8aRzIJE0vFgDtF7EgDAZYNiD8jJSb2AMyfuiKkxljVtKnWh/275jN6zP0gm1hoW2PnYrS3
	kCX2N0FQodQFe+qenKygXyQvPaoF/ywH9v95kSUpEtQrtOsJE9Pz19uHXLxivn10qKNUsJ/vH1L
	1Ql16m43MuQMLKZ1b/KwH
X-Received: by 2002:a05:6000:26ce:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4ec1d5ae8b5mr4497911f8f.42.1797527508508;
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm13044785f8f.42.2026.12.17.09.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:04 +0100
Subject: [PATCH v3 14/27] selftests/landlock: Make audit_message large
 enough for any exe filter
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-14-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

audit_filter_exe() copies the filtered executable path after the
audit_rule_data header in struct audit_message.  The message buffer was
sized as PATH_MAX + 200 bytes with received records in mind, but
struct audit_rule_data alone takes 1040 bytes.  That leaves only 3256
bytes for the path, while the kernel accepts up to PATH_MAX bytes, so a
long path overflows the message.

Size the buffer for an audit_rule_data followed by a PATH_MAX string.
This only makes the buffer larger, so received records still fit.

Also check that the request fits in the message and return -E2BIG
otherwise, in case exe_len does not match the filter's buffer.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index 1e533b4e26db..173dcd1088db 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -41,7 +41,11 @@ struct audit_message {
 		struct audit_features features;
 		struct audit_rule_data rule;
 		struct nlmsgerr err;
-		char data[PATH_MAX + 200];
+		/*
+		 * Large enough for an audit_rule_data followed by a PATH_MAX
+		 * string (see audit_filter_exe()), and for received records.
+		 */
+		char data[sizeof(struct audit_rule_data) + PATH_MAX];
 	};
 };
 
@@ -171,6 +175,9 @@ static int audit_filter_exe(const int audit_fd,
 	if (filter->record_type != AUDIT_EXE)
 		return -EINVAL;
 
+	if (msg.header.nlmsg_len > sizeof(msg))
+		return -E2BIG;
+
 	memcpy(msg.rule.buf, filter->exe, filter->exe_len);
 	return audit_request(audit_fd, &msg, NULL);
 }

-- 
2.56.1

