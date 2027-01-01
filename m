Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796082;
	b=VqLcmr3+2PPq3xhHEQJ82Ns6ZK7Feg+INTAVDAqXtDBsVKx0DK/aG5/5wBgOO2Chs2q1
	 smk6M4Lf4pUNbkOpRivkrz52fkM7J1/Fi8m6vyU1g/124nC/9UjkKh5GY8ijrfGgahikz
	 wE014INEyRtd0oJGYpFzaB+KBKDtYk09z5vwZ+Nmd6i/M7UOP9HeQWKcbcAjw1F50aJl+
	 hfQZIGvTnLk0Lhv6kObUH+9ucAQZch92McdNHm6FdrkoUSLCSRlbk4H/PGkGcSuEusGyM
	 Ir6JLZXZyW7acJOLOyyo0GIUWTNS6XlhjgoSqz4dv0iXiRQqZJ2Wt0gyPbXZ7WmhPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=87gZHWRSx9C4nBhf2bKD2KVkfO5XpIfYmQxii7TFZZ0=;
	b=n/fY0ppqCuzvcuF+kKoLYJVVrWgly0//26rMEZuCcnK9jAQNcQKwnlh0BFkUJyN1kQwO
	 Hr6h+V/GsL0PrN1O5w7d/kCoQVMQjS4NIU2TI+CoxnYzgc1nxwsBoRc4UKr7l/gCwVY6Y
	 W2APR8CBhKRV2yrIoIOFMfwudCPnNWXQxJp/ab2U6qSeKBL6QhWT2Dhftqqlj0XJOcZdS
	 Z/UTZc8Te1jxdDUypeT3d/S8MKOa9+DB6WELun6i7hS/VK8Mfxlem7UBSqBvtBFoD7qSH
	 tfYPdzuEWJsm02kFge7/jIcEiOzcztIA/bjhGtaMRsaCuTqCKQHHLbLpaS6HQIHNCiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMt1xefS;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F8D606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 09:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMt1xefS
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so15461303eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 01:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796081; x=1799400881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=87gZHWRSx9C4nBhf2bKD2KVkfO5XpIfYmQxii7TFZZ0=;
        b=FMt1xefStpbjdxoAWEZCwsK1T22M43oDCS1b45yY6IloESXSWPgsG29tddi9Zfgd/S
         4yQsaT66dlqDxDqJVyHefASk436midtWXOId6K3AXCFRS+Ll2lL8Cv8PgtBD2aMnoixe
         InKnpwvsmHWAg+I2JNd4NGt+ct8ML63mk+vKFx/X6+XcuI4W1EBet8mbvbaBJIep1En2
         VLE/ZEy6kvtPiUUsKolI1VV0BPr4mFkzsnoyZapo3rzYwOzfWCanBXUi6mTGfA1lIYPM
         L/ryeQ8e+M+ksoMy8FfVgQaXLaVnYErYBi4FPFxe5EwiYB8tX/faHq3Ggy+WVEsS+11Y
         T1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796081; x=1799400881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=87gZHWRSx9C4nBhf2bKD2KVkfO5XpIfYmQxii7TFZZ0=;
        b=q/bYv+cTa9DGSypf+yQpD0nYdoBibM8VHhoVkKbsIqr2m/+ToZsgiRu22lChEuZpB9
         iAY4WNsSA7ieozQg9aZsnrmSbdS0bsE8qKfEVSuQFeH9Pjh6S38/g11PoO8TMOPJMpxg
         F7ntNZqJNj+5tZ4XPWttD/SRBaBwDYcHd2vgiGVV73/VfuCVr0nEeW24HZgJcmSvf3XE
         sLQDdWh052LOZRbCr4E3XnI47pgNNP9o56GddhK761sDjitBSjC0G/+PrXzqXotaQKhw
         PEfOtI91ykZRnmasbyyc0h/AekVNnmFW7n8UJC9xEclk8bI7crTW4M6CnVEj7leNi2Wf
         Spsw==
X-Forwarded-Encrypted: i=1; AL+hErEBiS2DUfYw95HVYEciNkS1GKIrd1CK7XEJyqTZtRti6ik+IAIoZIElea+PXIhkEc+cWxTl/5WaLwK25ms04EM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9LipYHA7wl50k+YDvYZGe3oIGlrTJMASX5lNInEoDxsbWbujD
	oYc3Mtmg1Pp/Yn0RwWbJUWvQYLzWMvfor2+Gc78E+v7vl1vHlYTnai9k
X-Gm-Gg: AZFdTZcMXp0NpiuWBCckM5XiUKQGDenXc+I8vXBEnv36XyYwgWaphpl0UoaJSBvMFrp
	HSNJpRbL9DeR5OoHTckHbWTY+FdMDaPYwCvqyU/QvAiEuqcna5CgEn66qIyP7jDOS+trjD9Ok7U
	DoCgyvt2CK8TPqjs1gxJ/h/mLlTsnVmkBHQCpy9QLJF6X33LH55mes0vFvz3dnok8gYu5XuLPZ4
	a01dTuHF9unxlWLv6wJjxvRXjaQwWoM/eHtnqHTOgX2Dcd5J+RVYCC3Shj7G3r9tnCclrdSEcu0
	vw+gJAsYGIzOcZHUD0+/5QX9iHVeRlRA+euz0HFAyn3DkU7JNiH1wAnsojvG2/e5DANHlqoVAeL
	BBpP9sHa00Z3eWA0ar09pp0YmspGp+HBO2Ry1Y4SQf2k70aTpaDkiy4jHRfh+doQSBiPIppv3Vj
	NwV9YeZrQLxCnBbHjmvarYPOF3fc9ycyO53baWY/NBKDe0wAgn2MvW6eZh/e278txfwi05UMcAV
	z1PY0k6HTYubgNT0EuS49iDN2gxyVAm8ne5Tu8KCORYbzBeGG4shd6ML5V4llNXCzyt+ZiDqMOK
	NdrfR5EoucnY2hioFtGf59KzVLk/L7Ywi7ZnjK4nw10pFA==
X-Received: by 2002:a05:7301:6181:20b0:38d:5dd4:c83f with SMTP id 5a478bee46e88-38d5dd4c882mr12903856eec.6.1798796080929;
        Fri, 01 Jan 2027 01:34:40 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:40 -0800 (PST)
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
Subject: [PATCH v7 3/5] tracing/fprobe: Support comma-separated symbols and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:20 +0700
Message-Id: <20270101093422.1854878-4-congnt264@gmail.com>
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

Extend the fprobe event interface to support:
  - Comma-separated symbol lists: "func1,func2,func3"
  - Exclusion prefix: "func1,!func2,func3"
  - Explicit :entry and :exit suffixes (replacing %return for lists)

Single-symbol probes retain backward compatibility with %return.

The list parsing is factored into a dedicated parse_fprobe_list()
helper that splits comma-separated input into filter (included) and
nofilter (excluded) strings. Tracepoint validation reports the error
position via trace_probe_log_err() so users can see what went wrong in
tracefs/error_log.

Update tracefs/README to reflect the new syntax.

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace.c        |   3 +-
 kernel/trace/trace_fprobe.c | 209 ++++++++++++++++++++++++++++--------
 2 files changed, 166 insertions(+), 46 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f3d603b80a6e..da76f59bb4d9 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -4324,7 +4324,8 @@ static const char readme_msg[] =
 	"\t           r[maxactive][:[<group>/][<event>]] <place> [<args>]\n"
 #endif
 #ifdef CONFIG_FPROBE_EVENTS
-	"\t           f[:[<group>/][<event>]] <func-name>[%return] [<args>]\n"
+	"\t           f[:[<group>/][<event>]] <func-name>[:entry|:exit] [<args>]\n"
+	"\t\t(single symbols still accept %return)\n"
 	"\t           t[:[<group>/][<event>]] <tracepoint> [<args>]\n"
 #endif
 #ifdef CONFIG_HIST_TRIGGERS
diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 15cb6f3dd5e1..172d7ad67cd4 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -189,6 +189,8 @@ struct trace_fprobe {
 	struct dyn_event	devent;
 	struct fprobe		fp;
 	const char		*symbol;
+	char			*filter;
+	char			*nofilter;
 	bool			tprobe;
 	struct tracepoint_user	*tuser;
 	struct trace_probe	tp;
@@ -565,6 +567,8 @@ static void free_trace_fprobe(struct trace_fprobe *tf)
 		trace_probe_cleanup(&tf->tp);
 		if (tf->tuser)
 			tracepoint_user_put(tf->tuser);
+		kfree(tf->filter);
+		kfree(tf->nofilter);
 		kfree(tf->symbol);
 		kfree(tf);
 	}
@@ -579,6 +583,7 @@ DEFINE_FREE(free_trace_fprobe, struct trace_fprobe *, if (!IS_ERR_OR_NULL(_T)) f
 static struct trace_fprobe *alloc_trace_fprobe(const char *group,
 					       const char *event,
 					       const char *symbol,
+					       char *filter, char *nofilter,
 					       int nargs, bool is_return,
 					       bool is_tracepoint)
 {
@@ -604,6 +609,9 @@ static struct trace_fprobe *alloc_trace_fprobe(const char *group,
 	if (ret < 0)
 		return ERR_PTR(ret);
 
+	tf->filter = filter;
+	tf->nofilter = nofilter;
+
 	dyn_event_init(&tf->devent, &trace_fprobe_ops);
 	return_ptr(tf);
 }
@@ -844,7 +852,8 @@ static int __register_trace_fprobe(struct trace_fprobe *tf)
 	if (trace_fprobe_is_tracepoint(tf))
 		return __register_tracepoint_fprobe(tf);
 
-	/* TODO: handle filter, nofilter or symbol list */
+	if (tf->filter || tf->nofilter)
+		return register_fprobe(&tf->fp, tf->filter, tf->nofilter);
 	return register_fprobe(&tf->fp, tf->symbol, NULL);
 }
 
@@ -1163,59 +1172,153 @@ static struct notifier_block tprobe_event_module_nb = {
 };
 #endif /* CONFIG_MODULES */
 
-static int parse_symbol_and_return(int argc, const char *argv[],
-				   char **symbol, bool *is_return,
-				   bool is_tracepoint)
+static bool has_wildcard(const char *s)
 {
-	char *tmp = strchr(argv[1], '%');
-	int i;
+	return s && (strchr(s, '*') || strchr(s, '?'));
+}
 
-	if (tmp) {
-		int len = tmp - argv[1];
+static int parse_fprobe_list(const char *b, char **filter, char **nofilter)
+{
+	char *copy __free(kfree) = NULL;
+	char *f __free(kfree) = NULL;
+	char *nf __free(kfree) = NULL;
+	char *tmp, *tok;
+	size_t sz;
 
-		if (!is_tracepoint && !strcmp(tmp, "%return")) {
-			*is_return = true;
-		} else {
-			trace_probe_log_err(len, BAD_ADDR_SUFFIX);
-			return -EINVAL;
-		}
-		*symbol = kmemdup_nul(argv[1], len, GFP_KERNEL);
-	} else
-		*symbol = kstrdup(argv[1], GFP_KERNEL);
-	if (!*symbol)
+	sz = strlen(b) + 1;
+	copy = kstrdup(b, GFP_KERNEL);
+	f = kzalloc(sz, GFP_KERNEL);
+	nf = kzalloc(sz, GFP_KERNEL);
+	if (!copy || !f || !nf)
 		return -ENOMEM;
 
-	if (*is_return)
-		return 0;
+	tmp = copy;
+	while ((tok = strsep(&tmp, ",")) != NULL) {
+		bool neg = (*tok == '!');
+		char *dst;
 
-	if (is_tracepoint) {
-		tmp = *symbol;
-		while (*tmp && (isalnum(*tmp) || *tmp == '_'))
-			tmp++;
-		if (*tmp) {
-			/* find a wrong character. */
-			trace_probe_log_err(tmp - *symbol, BAD_TP_NAME);
-			kfree(*symbol);
-			*symbol = NULL;
+		if (neg)
+			tok++;
+		if (*tok == '\0') {
+			trace_probe_log_err(tok - copy, BAD_PROBE_ADDR);
 			return -EINVAL;
 		}
+		dst = neg ? nf : f;
+		if (dst[0] != '\0')
+			strcat(dst, ",");
+		strcat(dst, tok);
+	}
+
+	if (f[0] == '\0') {
+		trace_probe_log_err(0, BAD_PROBE_ADDR);
+		return -EINVAL;
 	}
 
-	/* If there is $retval, this should be a return fprobe. */
-	for (i = 2; i < argc; i++) {
-		tmp = strstr(argv[i], "$retval");
-		if (tmp && !isalnum(tmp[7]) && tmp[7] != '_') {
-			if (is_tracepoint) {
-				trace_probe_log_set_index(i);
-				trace_probe_log_err(tmp - argv[i], RETVAL_ON_PROBE);
-				kfree(*symbol);
-				*symbol = NULL;
+	*filter = no_free_ptr(f);
+	if (nf[0] != '\0')
+		*nofilter = no_free_ptr(nf);
+
+	return 0;
+}
+
+static int parse_fprobe_spec(int argc, const char *argv[],
+			     bool is_tracepoint, char **base,
+			     bool *is_return, char **filter, char **nofilter)
+{
+	char *work __free(kfree) = NULL;
+	char *b __free(kfree) = NULL;
+	char *f __free(kfree) = NULL;
+	char *nf __free(kfree) = NULL;
+	bool legacy_ret = false;
+	const char *in = argv[1];
+	char *p;
+	int i, ret = 0;
+
+	if (!in || !base || !is_return || !filter || !nofilter)
+		return -EINVAL;
+
+	*base = NULL;
+	*filter = NULL;
+	*nofilter = NULL;
+	*is_return = false;
+
+	if (is_tracepoint) {
+		const char *c;
+
+		for (c = in; *c; c++) {
+			if (!isalnum(*c) && *c != '_') {
+				trace_probe_log_err(c - in, BAD_TP_NAME);
 				return -EINVAL;
 			}
-			*is_return = true;
-			break;
+		}
+		b = kstrdup(in, GFP_KERNEL);
+		if (!b)
+			return -ENOMEM;
+	} else {
+		work = kstrdup(in, GFP_KERNEL);
+		if (!work)
+			return -ENOMEM;
+
+		p = strchr(work, '%');
+		if (p) {
+			if (!strcmp(p, "%return")) {
+				*is_return = true;
+				legacy_ret = true;
+				*p = '\0';
+			} else {
+				trace_probe_log_err(p - work, BAD_ADDR_SUFFIX);
+				return -EINVAL;
+			}
+		} else {
+			p = strrchr(work, ':');
+			if (p) {
+				if (!strcmp(p, ":exit")) {
+					*is_return = true;
+					*p = '\0';
+				} else if (!strcmp(p, ":entry")) {
+					*p = '\0';
+				} else {
+					trace_probe_log_err(p - work, BAD_ADDR_SUFFIX);
+					return -EINVAL;
+				}
+			}
+		}
+
+		if (strchr(work, ',')) {
+			if (legacy_ret) {
+				trace_probe_log_err(strlen(work), BAD_ADDR_SUFFIX);
+				return -EINVAL;
+			}
+			ret = parse_fprobe_list(work, &f, &nf);
+			if (ret)
+				return ret;
+		}
+
+		b = no_free_ptr(work);
+	}
+
+	if (!*is_return) {
+		/* If there is $retval, this should be a return fprobe. */
+		for (i = 2; i < argc; i++) {
+			char *tmp = strstr(argv[i], "$retval");
+
+			if (tmp && !isalnum(tmp[7]) && tmp[7] != '_') {
+				if (is_tracepoint) {
+					trace_probe_log_set_index(i);
+					trace_probe_log_err(tmp - argv[i],
+							    RETVAL_ON_PROBE);
+					return -EINVAL;
+				}
+				*is_return = true;
+				break;
+			}
 		}
 	}
+
+	*base = no_free_ptr(b);
+	*filter = no_free_ptr(f);
+	*nofilter = no_free_ptr(nf);
+
 	return 0;
 }
 
@@ -1250,6 +1353,8 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	const char *event = NULL, *group = FPROBE_EVENT_SYSTEM;
 	struct module *mod __free(module_put) = NULL;
 	const char **new_argv __free(kfree) = NULL;
+	char *nofilter __free(kfree) = NULL;
+	char *filter __free(kfree) = NULL;
 	char *symbol __free(kfree) = NULL;
 	char *ebuf __free(kfree) = NULL;
 	char *gbuf __free(kfree) = NULL;
@@ -1280,7 +1385,8 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	trace_probe_log_set_index(1);
 
 	/* a symbol(or tracepoint) must be specified */
-	ret = parse_symbol_and_return(argc, argv, &symbol, &is_return, is_tracepoint);
+	ret = parse_fprobe_spec(argc, argv, is_tracepoint, &symbol, &is_return,
+				&filter, &nofilter);
 	if (ret < 0)
 		return ret;
 
@@ -1296,6 +1402,15 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	}
 
 	if (!event) {
+		/*
+		 * Event name rules:
+		 * - For list/wildcard: require explicit [GROUP/]EVENT
+		 * - For single literal: autogenerate symbol__entry/symbol__exit
+		 */
+		if (filter || nofilter || has_wildcard(symbol)) {
+			trace_probe_log_err(0, NO_EVENT_NAME);
+			return -EINVAL;
+		}
 		ebuf = kmalloc(MAX_EVENT_NAME_LEN, GFP_KERNEL);
 		if (!ebuf)
 			return -ENOMEM;
@@ -1331,7 +1446,7 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 							NULL, NULL, NULL, sbuf);
 		}
 	}
-	if (!ctx->funcname)
+	if (!ctx->funcname && !filter && !nofilter && !has_wildcard(symbol))
 		ctx->funcname = symbol;
 
 	abuf = kmalloc(MAX_BTF_ARGS_LEN, GFP_KERNEL);
@@ -1357,13 +1472,16 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 		return ret;
 
 	/* setup a probe */
-	tf = alloc_trace_fprobe(group, event, symbol, argc, is_return, is_tracepoint);
+	tf = alloc_trace_fprobe(group, event, symbol, filter, nofilter, argc,
+				is_return, is_tracepoint);
 	if (IS_ERR(tf)) {
 		ret = PTR_ERR(tf);
 		/* This must return -ENOMEM, else there is a bug */
 		WARN_ON_ONCE(ret != -ENOMEM);
 		return ret;
 	}
+	filter = NULL;
+	nofilter = NULL;
 
 	/* parse arguments */
 	for (i = 0; i < argc; i++) {
@@ -1451,8 +1569,9 @@ static int trace_fprobe_show(struct seq_file *m, struct dyn_event *ev)
 	seq_printf(m, ":%s/%s", trace_probe_group_name(&tf->tp),
 				trace_probe_name(&tf->tp));
 
-	seq_printf(m, " %s%s", trace_fprobe_symbol(tf),
-			       trace_fprobe_is_return(tf) ? "%return" : "");
+	seq_printf(m, " %s", trace_fprobe_symbol(tf));
+	if (!trace_fprobe_is_tracepoint(tf) && trace_fprobe_is_return(tf))
+		seq_puts(m, ":exit");
 
 	for (i = 0; i < tf->tp.nr_args; i++)
 		seq_printf(m, " %s=%s", tf->tp.args[i].name, tf->tp.args[i].comm);
-- 
2.25.1

