Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796086;
	b=BEVROWTl9A28Oei/BgJ24Fvu6QwbjqDlHmv5MBtrZ3oJ0dTxjf6u/iYIVNCYnuWysIDm
	 UaNYydbFxmDuV+oBsd/8TNrU3V1s/RUyAXgl1o4eBptNbz5fOaWNCn7Nj9LACLSUPX+Pi
	 J65t4eOyNv2a6+GWnhoVQ0Va/RVMLfwfUfH9BfTY+UJLvHZOiIOmeXKbRFWZN32rlHP3f
	 Aw9m+umo95vlwMv63m+FCf+S0F5HbWyS4JSGeruBQeqAz8OKocZxSL6hhUF91vcJPkq/n
	 I5TsOmmgseQewxeOdzGL/FKAajNhAiX7DAWxRS4TSlVIYp5eoazEQhUG6nmbQCAlhaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
	b=qNpCvi+WcbQ5hBJYBv/8021pWFzvqRrT9ZXkEBPIvni2gtH9aOcXv5YxbUPQoqJyuJm2
	 yH04yDXflmFwvQLFGgKBrDLTsZ0LPIZa+aIGiRejFbLSOjfRRzDGyHGRj8bjwCqHxw5jE
	 04VaTFK7goNuXRDPXiZv3d91s2XJHASPF1mm7T0FhQT7sjzd1O6RV5P+/P+Im5qY+IjK0
	 8i2bphcvcvNHBtkfR7IhxmfM5CLb8o5yCwS+el1BNwTWobW4c3SCBRbI8ItnYFajNf0A8
	 l4vq/BcKv5HkKXtZ5WUb3pu35CYZzi79zdJxX4nmPIJ9tQBVhGMHKaK7hEoD8ZUFbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E890606A68A
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 09:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E890606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so13851545eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 01:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796085; x=1799400885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=KZssNoGTfLzH8Brq3jkfeHBol2yLqU7fHfwz5GpRMGKx1CNOmZJQpQCsPjdt2m926Z
         qsgvPr2EuJlyf+uZxtnsluN0xWw9cX3tE9wzKBinfGr5I3JiTCjcgyMXX8z/flKBsfVb
         GTm/XsvUcB2HngbCLRilnUcjYe1dwbZQi+4p/rFWF18diM1Ns0kR8ZL+lnadxudGzQhM
         xA1zf1eFGjuUYVN7xfBkLeqkvezi5GXWVjyt9Y6uimRVLIU5vl5OGt0gpGn7qTxP1P0K
         vLMNrWw64kpp8tQC1A6Bv6OmyCxF4i6ebyT21b8XRE5zw9Gfw499UEApOQHFZgLVdC+F
         jgEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796085; x=1799400885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=glyidWRA8yLvRNGVOB2+q8GKksqtfXp0XAQKxhxhMyGZShAZy8tUt1Dqq/utZuCWI/
         n+xZe+PxLVwaJleM+6fb1V71hfdiGQsuCwELuZJKXWRiGhc82Z8HB4ogf7VYhv9B6ke+
         9lNbJ3lwToZnBUmwYvNv5GsnCOl3oQe02jDb4z4isXLrK0FJzloo+GeBpyNpRSjF0GIS
         lXjo1crwBPwTLuTm/YMua5b37UrX9B7ZZHw04G4pSJjaGvrRNV+dwKbYi7SQFetbtYsu
         1TEZ1t2uSpvjTujd1M3fmAY1R6wAwAhOeOwp0SbFDcgYa6bDtTvIsxWxaj0MS1y+uaPo
         M0Zg==
X-Forwarded-Encrypted: i=1; AL+hErG391ZNaxYF7BX62caxOS4WQgFnqAaZhZOm8vUr9X/L++7pcBQb3KNL//OF3GqWkT7+ebVXwItIHKl/euaYkXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiikgn6KuK5bice00Dz0JERq4U1yo0pXn6NZIs9zXD0nc3kZi9
	lZ/NssSnijKSXhuYUWmL8RJTEDxY4fev8zXgiDn1MpRL25V8SW6RaNAT
X-Gm-Gg: AZFdTZd2sa7CzmbcRlTK7la2DKdyhJ3XhWxvEsrHtaZy8HgBH2zdS4k0my6Wab0GxFu
	7yMmIz/qMxVQSl5P95Kj8fP805iWm9G3d2s4v4XwxX4IVdEtCul9GRuJ5jAyG4OIiptHG/kLCnc
	P01DyzsboWhrdykkF0Jg5LxlLjn/zMZX1mKCLA3znRvrTow9dCdIFk+RBeRo4zTleSvOsdQBUNX
	wu7Rx+j1eZr+eLWfCDW39+MLcae5gPrCb9TIXub6r3nrF5jJitktFRfxEhwSHBAgT7PF8obk9Zy
	Hk2z5t5urUsezU/nbDJh7wiNMFKb6Gt9+9Z9COl74yCJELYI8IA+V7EWE7Is+ka4Ktr8mPWDCI7
	RPE56ow5Smp7tXHLui5Or2jM0lFiV0Uj3XheWt07gf5Ct/ofYGXeESIhXQq+59Yr6NBJWaN8YMD
	FycpRAIwU+bFDMYIUimwnx9K51b4zct5cEyscB5DhNwSsYVBYtUmRHe4yGlS/NIbOTRKs3iCrMl
	3kVTejtPFK4kDMJgjaqcLEQieiXv1+2EeSbALI1fSRPCJ+K4UXk9oca2l46j8CeEF+Csv9bBs0B
	zA1XrDLq7Lv/5kJCnOOcjjQ4ULY11CKVzboY+RFW5w9tTg==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr40886786eec.6.1798796084629;
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/5] docs: tracing/fprobe: Document list filters and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:21 +0700
Message-Id: <20270101093422.1854878-5-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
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

From: "Seokwoo Chung (Ryan)" <seokwoo.chung130@gmail.com>

Update fprobe event documentation to describe comma-separated symbol
lists, wildcard patterns, exclusions, and explicit :entry/:exit
suffixes.

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 Documentation/trace/fprobetrace.rst | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/Documentation/trace/fprobetrace.rst b/Documentation/trace/fprobetrace.rst
index 3439bc9bd351..96e62eaec53f 100644
--- a/Documentation/trace/fprobetrace.rst
+++ b/Documentation/trace/fprobetrace.rst
@@ -25,14 +25,17 @@ Synopsis of fprobe-events
 -------------------------
 ::
 
-  f[:[GRP1/][EVENT1]] SYM [FETCHARGS]                       : Probe on function entry
-  f[MAXACTIVE][:[GRP1/][EVENT1]] SYM%return [FETCHARGS]     : Probe on function exit
+  f[:[GRP1/][EVENT1]] (SYM|PATTERN)[%return] [FETCHARGS]    : Single target
+  f:[GRP1/]EVENT1 SYM[,[!]SYM[,...]][:entry|:exit] [FETCHARGS] : Multiple function
   t[:[GRP2/][EVENT2]] TRACEPOINT [FETCHARGS]                : Probe on tracepoint
 
  GRP1           : Group name for fprobe. If omitted, use "fprobes" for it.
  GRP2           : Group name for tprobe. If omitted, use "tracepoints" for it.
- EVENT1         : Event name for fprobe. If omitted, the event name is
-                  "SYM__entry" or "SYM__exit".
+ EVENT1         : Event name for fprobe.
+                  - For a single literal symbol, if omitted, the event name is
+                    "SYM__entry" or "SYM__exit".
+                  - For a list or any wildcard, an explicit EVENT1 is required
+                    (group name can be omitted); otherwise the parser rejects it.
  EVENT2         : Event name for tprobe. If omitted, the event name is
                   the same as "TRACEPOINT", but if the "TRACEPOINT" starts
                   with a digit character, "_TRACEPOINT" is used.
@@ -40,6 +43,12 @@ Synopsis of fprobe-events
                   can be probed simultaneously, or 0 for the default value
                   as defined in Documentation/trace/fprobe.rst
 
+ SYM            : Function name (or entry in a comma-separated list).
+                  - Entries prefixed with "!" are exclusions.
+                  - ":entry" suffix probes entry of given symbols (default).
+                  - ":exit" suffix probes exit of given symbols.
+                  - "%return" suffix probes exit of a single symbol.
+ PATTERN        : Function name pattern with wildcards (You can use "*" or "?").
  FETCHARGS      : Arguments. Each probe can have up to 128 args.
   ARG           : Fetch "ARG" function argument using BTF (only for function
                   entry or tracepoint.) (\*1)
-- 
2.25.1

