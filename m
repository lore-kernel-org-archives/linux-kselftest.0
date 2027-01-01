Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779201;
	b=O7ojBASo3s64OSra9eMnYiTC4S5tLtXlzJVGJT9eLPMcOEFhPdaXzlFc/VCFTIXFYrej
	 RdhTeOKA3ochSisTrTGsknithwWjeGbs8avaxTtMXHJCAr32gc7tWO3lBKhXQ/m8TpV9L
	 09I4/Vq4GXrOVmuTBymKOOg1Egej7rCP+Z4BNKTiWT6IUrz1ddVXpuu1RYLyhZut66q21
	 OR+DoKa6xbdi+usTPvjWP7otqkY4Ese17oNx+pr/BjDjlNo0ZGgEvoyXkPhtuehkGU1sz
	 lIf7lDoywqNI2SOKISXH66EaFBgyK3sTwBIW7iNWsxjlJ62yKIBfeBZTPUSIBvUVkSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4SdVD0qYMFLu0SWQgcAj1e91HSGFvIQF5e/qL+4SQ5I=;
	b=p37EhmyAeOYzj34RDBEx/ctqdhbuA6Jy5XYmt/vfJnNezy3ewi06mCX6a/IdIU16IDfd
	 DUXlaGisX7CdTJswiPK5TtLyarTPbWFyP6+ekj4v/Xw3Pst+w265/rfrEba7i0MVqp4Fm
	 Cil8bNctCf8aPEAWrlQwOHRTbuEIoz0QbzGaMMFPT2cggCPbWXbz8NwHn6MW1o8Jhkg20
	 YcduaV0ehelkwKe3f1NtHGZvxYTjuOnXmZBDXE23YMBHM35j7q08rCyR+1Pdxm4soP4Xt
	 9K/wrf/REnoZVXPBoM8ISyP8ZfWWqTZhzN2qS/W8r0y2YmQoJ7xLeC0DZ9B4R0GOuVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiC2qIuG;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B28A606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 04:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B28A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiC2qIuG
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso1612881a91.0
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 20:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798779200; x=1799384000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SdVD0qYMFLu0SWQgcAj1e91HSGFvIQF5e/qL+4SQ5I=;
        b=kiC2qIuGwpJBT0Zo89disp2zx8C8hAJ0W17pQsxAzTk2yQaIQAbAi6VJGkofawadbL
         Vpx639Ais5YRqK39q4VOlwuG3xM+IA8BfWp81dMcvJPvGJ0VXevV9JZj8COcEP7kzsWD
         kyfFDtRraPMBEPE6kPG+A8ma5aFRQhHUYHiqlvjBf7ZbbYUXuS1bZI7s0mgOnK02wXPc
         SGZQVZnZV7nGRrFM3wgPw5xkVzch1SKdFCu2suHziKtAd4IUHWnm+eLlLfz8QB6cx9bh
         mpOV6bldiu6kAganXHwhFphiqBfL5q5eaCmx4IiaGghRE8VKUU8sMWP0oCRvliJ9DZGj
         Bvbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798779200; x=1799384000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SdVD0qYMFLu0SWQgcAj1e91HSGFvIQF5e/qL+4SQ5I=;
        b=zHQZutHtMmn77h/jOgjx/C7DSzpjI/iZnCF1ooRdeMrSCLW2ZQFhX7Qbg7ktNbKQXQ
         1WPKgdFpl4NBdpvIHuFXoKS3sxseaQnoO6dLPD/urLRL/+SvondAP20NRwi6UbPLn9fF
         fo+5NvWaSLt04JPr0n40VUYikmE4M5xNsFAatiD7zOqqtccKARHSIHUTwZOG84Zfzs5k
         +cp8FkDiFyGC50RfZL6JjNEzPDnenaRtWcxNQMiy+ypGiBGjq3EptWc+TwjWgLf18NHx
         tbi/gi715iOjNriXASy8T/pRYoeXlERAI5EVC1qcEmiHedKZw4Z8te8h/3GaGQmI7rs1
         lzJQ==
X-Forwarded-Encrypted: i=1; AL+hErGH2+sHouRi+sXg2LVUSwwh9oqXwxapUF1HR9IJIQLsjot00sTi5qbN4iina/vhyIOLdNu+UY2HoOumfj/hUV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIVbEfGWyJ39731K4DHzTRd5hf8/NcgCerSpmX3sdiO4Cena28
	+Ohp6g3ieU39WUdWApNnY932IpCq88xkVQI1ehtpoxDIvTwm1+Zvim/n
X-Gm-Gg: AZFdTZcp3P2E6MPYmQBzRqZb1j8Hx6HSyqRvJiYXNQ4qMdfSgnXE6i4IfJcNXa0iBKB
	OpQJnH7bhEel+FgUsKTODsIFDx3nTXA6k1Z/oCY6LylItPSJm1MDP4088gDWC1vhQCbFwynLeY/
	LBe2sMjTQBGitqBk0huxy8BBQ8Jq+DQQkQ8pf8mu7o7KqvTyAdkaRMMOY2keiivvy6ZaDsyvh8S
	PMMjJnIiwg2MemwHX0ehs04ybXktHA6MxXeKzAXWb5iySfnItt4e+kC5UhwLdPrs3sMwGXQdGSP
	fKzGPYjfWOggZEQmED2MDLUBpH+pinpbzw70MoWjfAR36LwRyzKAnuWPWGoVLnJ6ig5FLES5tNm
	n232HE/W6WtsJwz+33xuIAPDcC4qJSCK13E8pYXzDef3P8KunD6Dh6dm43Dmscg2QEEZYBn/0Zy
	5enfRXXrlT/SDFyUAWlayqIurhH/9UC8XOGa8OUYMuwk58kxBoREKJldOvtisE2kSlbVMUhkkz8
	LilO83PmM+tT6qqYXpKJWR1MSbfnj5D7aj+JfUIRu+edNIxSl92BJWqt/Qqql+enw9TFQ9ltSP9
	QsXGMaGwubK4hGx7xxErkBWbj2xZ0kQImTxKXRiZg0oMxd18qkLj3TBCKZ8D8MAUYMKFf9qLTA5
	LLV1k33CCNMkjfuOj7UoNEd2w97JMs0kd2gEyeWJp8nRfeHYwPra1
X-Received: by 2002:a17:90b:3c0c:b0:3bc:e3ff:46b with SMTP id 98e67ed59e1d1-3bce3ff05c9mr6347667a91.29.1798779199555;
        Thu, 31 Dec 2026 20:53:19 -0800 (PST)
Received: from localhost.localdomain ([61.254.9.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm61896228a91.1.2026.12.31.20.53.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 20:53:18 -0800 (PST)
From: "Youngung So" <hiroyn7124@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	shuah@kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Youngung So" <hiroyn7124@gmail.com>
Subject: [PATCH] tracing: Require locator type prefixes when assigning filter types
Date: Fri,  1 Jan 2027 13:53:05 +0900
Message-ID: <20270101045305.48237-1-hiroyn7124@gmail.com>
X-Mailer: git-send-email 2.54.0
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

user_events allows custom struct fields with caller-provided type names
and sizes. Its validator setup recognizes dynamic locators only when the
type starts with "__data_loc " or "__rel_loc ". In contrast,
filter_assign_type() searches for those tokens anywhere in the type.
A custom struct name containing a locator token and "char" can therefore
be classified as a dynamic string without a corresponding validator.
With access to user_events_data and an enabled string-filtered event,
filter evaluation can interpret the struct data as an unchecked locator
and read beyond the event record. This was observed with KASAN during
strncmp() in the event filter path.

Require the locator token and its trailing space at the start of the
type, matching the format emitted by trace event field declarations and
the user_events validator setup. Keep custom structs as ordinary fields
rather than treating part of their name as a locator declaration.

Add user_events tests for absolute and relative locator tokens, including
embedded tokens, in custom struct names. Require string filters on those
fields to fail with EINVAL while numeric filters remain accepted. Check
that genuine absolute and relative dynamic string filters still work.

Signed-off-by: Youngung So <hiroyn7124@gmail.com>
Fixes: 9872c07b14e5 ("tracing/user_events: Set event filter_type from type")
---
 kernel/trace/trace_events_filter.c            |  4 +-
 .../selftests/user_events/ftrace_test.c       | 79 +++++++++++++++++++
 2 files changed, 81 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index f76857a5a..8280291fb 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1481,14 +1481,14 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
 
 int filter_assign_type(const char *type)
 {
-	if (strstr(type, "__data_loc")) {
+	if (str_has_prefix(type, "__data_loc ")) {
 		if (strstr(type, "char"))
 			return FILTER_DYN_STRING;
 		if (strstr(type, "cpumask_t"))
 			return FILTER_CPUMASK;
 	}
 
-	if (strstr(type, "__rel_loc") && strstr(type, "char"))
+	if (str_has_prefix(type, "__rel_loc ") && strstr(type, "char"))
 		return FILTER_RDYN_STRING;
 
 	if (strchr(type, '[') && strstr(type, "char"))
diff --git a/tools/testing/selftests/user_events/ftrace_test.c b/tools/testing/selftests/user_events/ftrace_test.c
index b9c75202f..31aa61372 100644
--- a/tools/testing/selftests/user_events/ftrace_test.c
+++ b/tools/testing/selftests/user_events/ftrace_test.c
@@ -591,6 +591,85 @@ TEST_F(user, print_fmt) {
 	ASSERT_EQ(0, ret);
 }
 
+static int set_filter(const char *filter)
+{
+	const char *path = "/sys/kernel/tracing/events/user_events/__test_event/filter";
+	int fd, ret, saved_errno;
+
+	fd = open(path, O_WRONLY);
+	if (fd == -1)
+		return -1;
+
+	ret = write(fd, filter, strlen(filter));
+	saved_errno = errno;
+	close(fd);
+	errno = saved_errno;
+
+	return ret;
+}
+
+TEST_F(user, filter_struct_names) {
+	static const char * const names[] = {
+		"struct __data_loc_char",
+		"struct __rel_loc_char",
+		"struct prefix__data_loc_char_suffix",
+		"struct prefix__rel_loc_char_suffix",
+	};
+	struct user_reg reg = {0};
+	char command[128];
+	unsigned int i;
+
+	reg.size = sizeof(reg);
+	reg.enable_bit = 31;
+	reg.enable_addr = (__u64)(uintptr_t)&self->check;
+	reg.enable_size = sizeof(self->check);
+
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		snprintf(command, sizeof(command), "__test_event %s data 4", names[i]);
+		reg.name_args = (__u64)(uintptr_t)command;
+		ASSERT_EQ(0, ioctl(self->data_fd, DIAG_IOCSREG, &reg));
+
+		/* A struct name must not turn the field into a string locator. */
+		ASSERT_EQ(-1, set_filter("data == \"Test\""));
+		ASSERT_EQ(EINVAL, errno);
+		ASSERT_EQ(strlen("data == 0"), set_filter("data == 0"));
+
+		close(self->data_fd);
+		self->data_fd = -1;
+		ASSERT_EQ(0, clear(&self->check));
+		self->data_fd = open(data_file, O_RDWR);
+		ASSERT_NE(-1, self->data_fd);
+	}
+}
+
+TEST_F(user, filter_dynamic_strings) {
+	static const char * const types[] = {
+		"__data_loc char[]",
+		"__rel_loc char[]",
+	};
+	struct user_reg reg = {0};
+	char command[128];
+	unsigned int i;
+
+	reg.size = sizeof(reg);
+	reg.enable_bit = 31;
+	reg.enable_addr = (__u64)(uintptr_t)&self->check;
+	reg.enable_size = sizeof(self->check);
+
+	for (i = 0; i < ARRAY_SIZE(types); i++) {
+		snprintf(command, sizeof(command), "__test_event %s data", types[i]);
+		reg.name_args = (__u64)(uintptr_t)command;
+		ASSERT_EQ(0, ioctl(self->data_fd, DIAG_IOCSREG, &reg));
+		ASSERT_EQ(strlen("data == \"Test\""), set_filter("data == \"Test\""));
+
+		close(self->data_fd);
+		self->data_fd = -1;
+		ASSERT_EQ(0, clear(&self->check));
+		self->data_fd = open(data_file, O_RDWR);
+		ASSERT_NE(-1, self->data_fd);
+	}
+}
+
 int main(int argc, char **argv)
 {
 	return test_harness_run(argc, argv);

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
