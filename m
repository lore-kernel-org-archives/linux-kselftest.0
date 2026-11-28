Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903302;
	b=mDp6RnQpnEa9dY0s6Eiw9VhjWBSvBp4AvL76rNCKK86DdisV30mAPmzr3wucCT6k6C8E
	 lyEwwale5sujgoJCVqbzk3KM7krWShVJAZfmTyevqaXmICQ7vjw8dpZPfmYJuA8KpOf0i
	 yUtSpSPrjD1m7EX5kqN3Z+4tsnyI6ERLe8pqNtwLVuETT1/FI6HkN0pzQ31CXGVUtr9tt
	 EXZttJRbqmtK+0H5+j8QYqKT//PdnLwakEcW8b01Z0OqPU2amHp6exQBw0nffUvzxLQt+
	 ywUdu1AhezxAfPywmhaoKdyuLfz+G00pD2S16jbvfXmC7MkyCJ4p+OlygVq7K4bZTpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QXREmxgDC0Vns+sVsQWabCvCAMBuTBsUNXF77uvCW9Q=;
	b=GphjquqcNPVzz2u+UovGfj+52fpVeKfoqm9gO5gisGhQSANb2vUYoTzDmFG7b4u1RlfJ
	 0TYruX6GLuGkZwehh9o7FX5ahjuX2AcfX8nE5NIch/iwFXQdPwPwCnLF8L5MTqAnVwCBe
	 h7uzjyCx2bG/wKLmgQZEojlXR6KSiOtlDUHxm+NUtNLpdhWCQC/Sy2/F3dNAgkT9GklG2
	 5lwhYtQs+Hplh9vr/tFGafrT9ZMYpD1CaP0UJMe113v59xrrN7jBBekLh+Jb9jF36Bb6d
	 fK853xZNzRJi9NMVM1wpRosrIYo0wCiPDnxQofFJdqodn33JLk0dE1zKBDPqRjA+tOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POk+XjZa;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CEB606A31C
	for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 22:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CEB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POk+XjZa
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so71590025e9.2
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 14:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795903300; x=1796508100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QXREmxgDC0Vns+sVsQWabCvCAMBuTBsUNXF77uvCW9Q=;
        b=POk+XjZaKbxsyXUGV2RUFVfW6v38kUNQdxAPzCLw2m4d5pI1xhj4SFJoTIQju7pe9s
         5dLEVyHkvF3CMR8yr2cJDbSx/Ns745J00XrFFxE0FcX306V3siv7N9D1kkw69Zv19wHB
         8Khx92zUkhSZwTLXDeqyQ/jsJkxcjxjFeQVA/Zu3R+KbQsy9Wca2MDWbklBccEWXwv8s
         L/BQm4kel+7W0ZsSAz6Sh3R6Mo+aRZHxRz5qofLnxu9HV5D9+J6HKVCR5DfX1zi+4U+o
         sqEFp+WyKvzfL5nthiya3GZRX2lYaNB5FN5NZoEoMU9g/ajGdVFscHi/W6BAGitvaM/l
         QJ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795903300; x=1796508100;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QXREmxgDC0Vns+sVsQWabCvCAMBuTBsUNXF77uvCW9Q=;
        b=IisjBvRCUzgIVL0RjCYPz2twIrZ+JmhoWmdjaJY0YsK8FQ+0gG1ksszRghHjOrUyW2
         3bQIHYUlfxYPDLhymnRTqtWkqz3WbKgUrRyS/nigeKp8HvyYeaeE6lXAsDdrlZfSF00M
         aGTXS7eU3EyLYxpYgN+RH5L9kODiBm2kiZ41J2WHGRybqk1Liw7wIQ6EA3hvznk74tcL
         SyC+g+DRCig25dBmO+0J8+k+zP749e+Frf/JJUxBjaT5F3+OK8uXKmJjFn9WAgogPwgz
         DzVhO72kbBqf4eGh+59WLodzfafuCOgr2E8g8XvnLOcYN6JNeKLTAepgpVNzXrTNCtSS
         KZTg==
X-Forwarded-Encrypted: i=1; AL+hErFDWbUMc75kyV19a+SLPhMMGCAUXheB1HQ2+nKHRsISDohPh4WFEDmnppsjnTsP8vOznkIbq4DnRBYf3TWydhE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BbiQwgL8EMfHIc3KyXdeE1jJBF20fS5f1uYN5JpquAmsAwI/a
	QyRSb720NJFnnCIjzfQrAoGXLxj5tX536htj62whoejl5golAlOUhGFN
X-Gm-Gg: AZFdTZdCx0GCIzEfN8Xq71GDmRH1KpGgrbdi3b3eFibAEy0Aq7wJJETkZkHZYCqoo1z
	/1Sq08UMh0/gimYPj7VIQuo88cKEKrJNYTBOsggjXVzgUCGbvC1qkGgD2MEHfTLnDTkv+PSb2nI
	IbRyNzoh4c2jNIpL8Zh3thEGpVlXK+BsCmLJkQ+caaJmQmDSFWhhYDkKsepEMv/pDb873huax7Y
	gQfzPOS+nsj7c2Sy+UiXDCclsrYN1+ytmSYAm5xjpOs5az4y8J7w2Akel9U5+W8HRopgO7iFV5i
	OAkX9LgwUy4i+MrvN6usc9NqTv4bfgV+Cn+tXP+F93yqdteTuq6+J6LKRNMbDqaUSMlGBDcXHdS
	enGFEpHODY3xBe811cm08g+pGm2v/swNUZ4ik19kLHUnloKNfj13jBDHU3umc9MjiFmi+U6PFTu
	NBx3BCUe7j6GsZnWLe7HX2p2oqsdlUnq0jEIYNhac9LTnpRFnW/PhdheJ7SOXFwVzYMVDm0lUzh
	CBDDmE62EDAQ573mvsaYWeC6IjekbI0tJjvdNtFlRzhSuuFRODuwHZ1WVuLKnfnwPmOr8hfC+zz
	CgYAvW4M2rNdB5oNprBE4sq5g90cBhiKfJVlixrEtb1UQlVTlS+v6gSrNWIi1D2zUPzCXuu+R85
	51oW+duXE2NihkU1Y7rLDF9W+CpLo7g==
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr618432325e9.22.1795903300132;
        Sat, 28 Nov 2026 14:01:40 -0800 (PST)
Received: from kutay-VMware-Virtual-Platform ([95.70.192.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm1197545e9.1.2026.11.28.14.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:01:39 -0800 (PST)
From: =?UTF-8?q?Nevzat=20Kutay=20Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
To: pasha.tatashin@soleen.com,
	rppt@kernel.org,
	pratyush@kernel.org
Cc: shuah@kernel.org,
	kexec@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	=?UTF-8?q?Nevzat=20Kutay=20Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
Subject: [PATCH] selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped
Date: Sun, 29 Nov 2026 01:01:30 +0300
Message-ID: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When all Live Update VM tests are skipped, run-vmtests.sh reports zero
passes and zero failures but exits with status 0. Callers that rely on
the exit status can mistake a skipped run for a successful one.

Return KSFT_SKIP (4) when all tests are skipped. Keep returning 1 if
any test fails and 0 if at least one test passes and none fail.

Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")

Signed-off-by: Nevzat Kutay Aydoğdu <kutaynevzat2006@gmail.com>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index d656ce58c5a7..574dee7b08ce 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -91,7 +91,14 @@ function main() {
 		echo "Logs: $output_dir"
 	fi
 
-	exit $((failed != 0))
+	if (( failed > 0 )); then
+		exit 1
+	fi
+
+	if (( passed == 0 && skipped > 0 )); then
+		exit 4
+	fi
+
 }
 
 main "$@"
-- 
2.53.0

