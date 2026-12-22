Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950548;
	b=WXTS+WZXIRJdcasXewgsUXT+/zeNjlUQJgFvYEcZ5rqFvLeYUaMxOzmKbqpRpYVEB8/1
	 maFkWRV0MVn1MUc2lP1sfHiBmdMihOYWeONOvDn/G0BhVsjx9XOn6AvBEptc8YFcS1ydh
	 Y3fdImZtHf7oPUgdBb3bJ2gcyrbEeB/zIWUE8ECuHywqXbzfFOJrtSfOZgfDPmkUcmA3q
	 FEuLsYNCXB8BEFX1t06QlnZTEBOmyF5Ylo86ul3Fp9SDSzC6uOik4Hrjfmv6qAfBtwiaS
	 R30ZU++YGiCKmAGPz/AFCykTIKSZXFxYWIMxGfEBETpsH/Xui1CM9mpRnnKAM7IAwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
	b=cGPMck86m9PfOkKjK+Z2HwnA6bl+4lgQn65aZ43P6Vlz3Dp3m6ff0vxVi9hlaOXB2tRM
	 wlEegHcLG+xekw1NbXIpw1PT6nltcBzsRIoW/HYkioPSp7QhNMjAhtJ09QUj9tvYbrySr
	 vdZ1Ufl7Cj+0hOu+9TqOgSFhi9b5qcF8MV3Cq9nDaZg6ls2lFOOXwfBjCVUXlk0xhhOYL
	 ifrgfgcsLpXjPjC6eGImTnsuiWT//d16l/xQDg1CsVM6h5htLfQle/Jw9cc3xByjchlqr
	 VKujUhfTH7ZxOvSgFSBT3e4cN8kZ2UVSmDVUI3tKQ8jVFGrmanXf/QplER7y7xm2BcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y74ZSOhD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700BA606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700BA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y74ZSOhD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so6603355e9.2
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950547; x=1798555347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
        b=y74ZSOhDBV1stJ7h/cEfbUuMuHVKR+yjItPkl9QTVxujg/ZEXSGg9nWd0jc6HBPRCh
         ZqUeAK75zr2Q7JJ3HlhjKn2YATDizc6xM64g4utvj5W1uL0KazUTeu7gnR5eS6uDsDXl
         qOvLviv/5DtTR2VPnTe4g0dSSX4wZGWq+fFYbJsOBBH+4b0PmghLYTviycGCrJ18XOsD
         JQ/BNt+DHaZuK0lXYLhOCcthf0knav68sTT32jDKQITCTlIZ2riiif+r0Rs/mJQfMnEq
         XU9rdRZ3pQ4fTkCM9sW/JA9WcbvLF5WowyBGSg/fTXu8h6/z5dQYeqk/UMu1qanW5inF
         pBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950547; x=1798555347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6vK9+4N4F2FqE9B7fsGg3/IxaF+RuDZSzO3IefekSI=;
        b=sRzlKm75LfeMmfBmtJ2CclxkpwHf9t9hUAXCV39cAaplxfBp88gyeUL9qD9PbjKnjQ
         iU0A+sEYilN7esPgQO6zonOnlbyYYseD9QSJcZAur4sq2mT3KpAlb2OK0pYoM7KKQlJN
         Aguc4GJaT63k/cyUjIsmYKVR+LsIf1NthEOGFfkTJxFE2wDyLHX3XwI/ddbMe+F//oYH
         +DUSw+UlA/p/Ccj8vn/h3UO46RO1EIkJld28Js1YLE9U6uSTlz8kr5YFD6oxmd06Qo/n
         O3YHwix08fQzdKUE23LVtQRhQu3/QpNTH+EvqJt3TTOkG23G11G2pb930RtYfq/HC0t2
         C9jw==
X-Gm-Message-State: AB4q+uG7fk4dYFdOdgVei6kVAbwjA8kGGC+P5gCwT+VSvI0ZC7VCZpMg
	qul481UxjeiSf2uzPMXoeWY16hHDSHOUJgp2xa6PwgoC9HCAzzITvlJn
X-Gm-Gg: AZFdTZcPB9Vy2jeftxUiWcJB6vthnNtNTwv8lcO0M6UKbgwD41oq5oZ+ruL6CxKAu4m
	zJUu1bS9ZcqyUAVpMOC821HQHwcJ01im6aoDGN6hz7dBVB7YP/uExaZtTo0/6MP6ZhSV2bKN01C
	vcswMgl62rBPBPXpk1i0O8NgKMAl0t5Vm6Ag5g4O5v8Ets1+GW6qxO6xMkZnWgMGUQRyiEAn+p+
	I693Vrp+j2icSBWeHcj3fEKfjeweQ4dVLh5c4CGSbKxIzcjfAjBJVuxVCMEUzlmc0OYaAgACDgf
	Aq2sLPH/bOGbXaokSVWJQlbA8olYmEMTB7Awr6N8rE2tPTrtSOjvOD8qaV56L1UxCLqUxtlJmaU
	iuan3agSE3dDODII/Xu3E3VfMTD3hGiUPT3qI/pLncl1+sVS6X+OVV1XAfkvp8v07qHi59ckwmN
	RnBKbE9OJTaZSx9eXuKqz4ieQxKkBpV9YgGLGJPcVct8NFH10fg2S4WKdGVBrX6AHQkNJh52rSg
	i+CJVHztP4dHeXk4BB4e3G7oueX6dTAXWMxrhkwri9OYsxZRajhr+1QQ3TiCJu8codqJ7RzYf9r
	9Amqtv/EtVV7MgtOshCC7PnTtWBrwZknhk/+vyeYU0MH2cTtYgZvtNwHymMHRLwb1iQR6+zyXeK
	UBXfPPbDGJz3S1Vqmbjec29gPX+ymG5FO
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr41905475e9.30.1797950546508;
        Tue, 22 Dec 2026 06:42:26 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm273439815e9.14.2026.12.22.06.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:42:26 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/proc: fix spelling mistakes in comments
Date: Tue, 22 Dec 2026 15:42:22 +0100
Message-ID: <20261222144222.63529-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Fix several spelling typos ('exeuctables', 'resore', 'ioclt',
'modifyer', and 'priviledges') in comments across the proc selftests.

Found by codespell.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/proc/proc-empty-vm.c  |  2 +-
 tools/testing/selftests/proc/proc-maps-race.c | 14 +++++++-------
 tools/testing/selftests/proc/setns-dcache.c   |  2 +-
 tools/testing/selftests/proc/setns-sysvipc.c  |  2 +-
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/proc/proc-empty-vm.c b/tools/testing/selftests/proc/proc-empty-vm.c
index b3f898aab..26687fa76 100644
--- a/tools/testing/selftests/proc/proc-empty-vm.c
+++ b/tools/testing/selftests/proc/proc-empty-vm.c
@@ -363,7 +363,7 @@ static const char *parse_u64(const char *p, const char *const end, uint64_t *rv)
 
 /*
  * There seems to be 2 types of valid output:
- * "0 A A B 0 0 0\n" for dynamic exeuctables,
+ * "0 A A B 0 0 0\n" for dynamic executables,
  * "0 0 0 B 0 0 0\n" for static executables.
  */
 static int test_proc_pid_statm(pid_t pid)
diff --git a/tools/testing/selftests/proc/proc-maps-race.c b/tools/testing/selftests/proc/proc-maps-race.c
index bf4c5073f..7c617c465 100644
--- a/tools/testing/selftests/proc/proc-maps-race.c
+++ b/tools/testing/selftests/proc/proc-maps-race.c
@@ -608,7 +608,7 @@ static bool capture_mod_pattern(FIXTURE_DATA(proc_maps_race) *self,
 		return false;
 
 	/*
-	 * The content of these lines after modify+resore should be the same
+	 * The content of these lines after modify+restore should be the same
 	 * as the original.
 	 */
 	return strcmp(restored_last_line->text, self->last_line.text) == 0 &&
@@ -942,7 +942,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_split)
 		first_line_changed = strcmp(new_first_line.text, self->first_line.text) != 0;
 		ASSERT_EQ(last_line_changed, first_line_changed);
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr + self->page_size,
 						  &vma_start, &vma_end));
 			/*
@@ -965,7 +965,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_split)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
@@ -1033,7 +1033,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_resize)
 					"Expand result invalid", self));
 		}
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr,
 						  &vma_start, &vma_end));
 			/*
@@ -1054,7 +1054,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_resize)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
@@ -1122,7 +1122,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_remap)
 					"Remap restore result invalid", self));
 		}
 		if (self->maps_file == MAPS) {
-			/* Check if PROCMAP_QUERY ioclt() finds the right VMA */
+			/* Check if PROCMAP_QUERY ioctl() finds the right VMA */
 			ASSERT_TRUE(query_addr_at(self->maps_fd, mod_info->addr + self->page_size,
 						  &vma_start, &vma_end));
 			/*
@@ -1145,7 +1145,7 @@ TEST_F(proc_maps_race, test_maps_tearing_from_remap)
 	} while (end_ts.tv_sec - start_ts.tv_sec < self->duration_sec);
 	end_test_loop(self->verbose);
 
-	/* Signal the modifyer thread to stop and wait until it exits */
+	/* Signal the modifier thread to stop and wait until it exits */
 	signal_state(mod_info, TEST_DONE);
 }
 
diff --git a/tools/testing/selftests/proc/setns-dcache.c b/tools/testing/selftests/proc/setns-dcache.c
index 60ab197a7..70389832d 100644
--- a/tools/testing/selftests/proc/setns-dcache.c
+++ b/tools/testing/selftests/proc/setns-dcache.c
@@ -50,7 +50,7 @@ int main(void)
 
 	atexit(f);
 
-	/* Check for priviledges and syscall availability straight away. */
+	/* Check for privileges and syscall availability straight away. */
 	if (unshare(CLONE_NEWNET) == -1) {
 		if (errno == ENOSYS || errno == EPERM) {
 			return 4;
diff --git a/tools/testing/selftests/proc/setns-sysvipc.c b/tools/testing/selftests/proc/setns-sysvipc.c
index 903890c5e..d03aa4838 100644
--- a/tools/testing/selftests/proc/setns-sysvipc.c
+++ b/tools/testing/selftests/proc/setns-sysvipc.c
@@ -49,7 +49,7 @@ int main(void)
 
 	atexit(f);
 
-	/* Check for priviledges and syscall availability straight away. */
+	/* Check for privileges and syscall availability straight away. */
 	if (unshare(CLONE_NEWIPC) == -1) {
 		if (errno == ENOSYS || errno == EPERM) {
 			return 4;
-- 
2.53.0

