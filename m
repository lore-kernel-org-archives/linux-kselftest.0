Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527487;
	b=PvYuLrBfe/YLHaihLDBVlt0B8kIuVTO3F/HT3qvkjhhwJQxdus9+MsY0hfVDhiWDQQ2M
	 fQJ5MfeKvvzNCicn4GDgpIsmyNM2rb0NnHeSHkeRLQvOjYwFHHd+3/v7Xvn4EOSlrxm49
	 dZDOS/q/E5JBIuPDqPdSaj4MCHWTyt2WHZID1M8aJMQH8RTKD9/ZNCWd+Ur056Ay7s11h
	 H4iFmFO8K7UCDSJQIt/Ch2q2i3GNOmz7oGUBAzjWXhoubMWR29kdvVmWtBhQfqdWzl7zd
	 PqaxQHGXwG5c9ZTnXbbGn/rYjPkyVPy1j4LopuCFODmpOMlZerah25fg7H4Lft7g5AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
	b=5laiPN939kirXhJ3cvwwi+EjZMCslu101UhoovfWT0TtGr4GKoo941xIUaRwP2NU59LJ
	 DIuwwjbaBj8LKLoqOqmhl9w5HH/Hv6GrDKGeA7QEp6rzzqucAATlnr+HFNQcx9gjtDsnh
	 hreLF5Xq3QHG+ThZZ1I1iYL9wOIQRkAecZtepGTeGxp1GtNY1ZO7GzYF1kJFp9lWFotdF
	 QR9shrsIvFV7Uhu1Z8+d3SQbKNINLnwpRKSIv1l5wthpBUWO5v1rYGa6TT6JVhq04Ap64
	 6zcqnrszsIv5Ti0UVWszqcWelzBLCrO2W6ZdrJzU9NPmvgy0Cwyr8IreEfygozovAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK1XkghA;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F07606A334
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK1XkghA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so667179f8f.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527485; x=1798132285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
        b=WK1XkghAuEK6URUjyVoIJGpXY0DcL+Z297ITlIavKQoDHAss+PwpGc5OUT85TLsmoG
         n+8vV3l8O6PZE0Be0kWlaLzRzzN7qEB0mVndCRVQ5cliQg9+ndbcXdc5rwEvXyUgcyG5
         Ig4yN7G33HHSoylXeAx2hcyfN2y/G1+MNNIW36gmWlBfksLX8nsbjzXuYpnleOxgFZri
         dxEME5ZzXHKULgNy3DT5bWOpexkKPONjSYIGOqbt+04MerQprGrYx04DEnhYe8rRb2Qx
         MRSLb7kWYirwxmJ0bmngCb5TvxeSJcrRaaeWU/kMfrrEDCwOxdWvW+2XVg84D3r04NGe
         Ba1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527485; x=1798132285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
        b=RMYlrziYuQ76TABN+aYI/luAWMLt/Mse6vWs13A8WYOGMqpiydxwzlLvzASyKFi59e
         ZiDDSL0LwZm7sG7iBpfHYY5RzZzGznet2q7RvDmnjwdoQxMbs1REPjh9GEAtTQ+d59zp
         bRJITzf7/2/pZd9cBXwg5hZhsPp15MVwRuZbW1UEG42nhQTaYnVOJd5wmfEPPpGRQgQZ
         eBiXLpivMgm7GCrs1KFPjikCQ4OhLb4F/3Fsb5kvz31/ame87zr/Wb8CACRt7Rm9FXY2
         Sat0k2ojN37+2hMmKYJs3EKIKeOrkVzOSd/c51ZQynCJpsZY3ppQfB9OjcOAwLtAvZpT
         B8yA==
X-Forwarded-Encrypted: i=1; AL+hErFzdlx65nNjgd/EOl1+WhCWs+HVHRGLcLmmdWPNnD79EHu4PDsbJEDUATFboVSw4cbUcpdSAbVMe1No+cIIMkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgMGDmzO1dHWW8ix+oiS0LNBn6E9i3nBGim8ZnqU1OYgTIKq1S
	EhBgxwu6oejwLBGCFmRyAHwVxg+6bT+COxMTdcFhXOi8n8HQ6wK98I+n
X-Gm-Gg: AZFdTZfTXMjr9yT6aAT8+r7BJLTCQ6/FTzYq89ZQ2Mb5xojknK9xBJ7GqYIjmbLhKcs
	GXIAcnZKmWGCw3KRtuOiPyCETAy8pKxylyA677wpsf0WGWGhwT/xXqL7SQ4mSn3Jla2nTbfACDg
	OuFItEmqAtTMvKT928jTFVndBUSWKnZBjV1l7etmqqY4RpX5gsfJbXnErJAEkborMKyiO882Uiz
	FCUKNd92QkpDPotu6avDqOXfknPTa1VvXYNgfZ+zq2KbURy3LeOJ45gapooTjJa+zMFAoog7v8t
	Asunlg5bQjRuasUbVaFp1qYrkJZsa3aTIKGhpVc4BYKPLcYSPZ0k2tbNW9y1SDfrx9pDjkfcNzs
	R0j9RX0mJfy7gm4De4l7J1dbEB1VMQzPax1/c6I/K366dvuH3oxLiyZJC8EEnilBfXXgtUBmRvm
	uzYI4NGTqDLJ1uG8e+hIQ6a+TrbJDRGEuqrvZbLiO4MaCKiVbZxVTlc2LG6tHQbA1z9hVOAbHKv
	oCsqEUH1lVKbVgN/e+BG199hXB6FspOmagX0HKBkZJedt9GGOwpOVFOVF168A3M6GuEsDXcTEbE
	1eEzEBpMEapJfh+iS/h/WtyhGtMzJyzNx6ZdeQCxNivk65UheRcUZHgi8ebF9ApvMwZr9kuCgJM
	=
X-Received: by 2002:a5d:5c89:0:b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4ec1f2a118dmr4318223f8f.36.1797527485409;
        Thu, 17 Dec 2026 09:11:25 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm13334652f8f.0.2026.12.17.09.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:25 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:51 +0100
Subject: [PATCH v3 01/27] selftests/landlock: Propagate grandchild failures
 in unix_scoping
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
Message-Id: <20261217-selftests-refactor-v3-1-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

scoped_vs_unscoped.unix_scoping starts a child process and a
grandchild process.  Add the missing check for the grandchild's exit
status and propagate it upwards.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 5dc0debacb2a..e006dba61652 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -608,6 +608,11 @@ TEST_F(scoped_vs_unscoped, unix_scoping)
 		ASSERT_EQ(grand_child, waitpid(grand_child, &status, 0));
 		EXPECT_EQ(0, close(stream_server_child));
 		EXPECT_EQ(0, close(dgram_server_child));
+
+		if (WIFSIGNALED(status) || !WIFEXITED(status) ||
+		    WEXITSTATUS(status) != EXIT_SUCCESS)
+			_metadata->exit_code = KSFT_FAIL;
+		_exit(_metadata->exit_code);
 		return;
 	}
 	EXPECT_EQ(0, close(pipe_parent[0]));

-- 
2.56.1

