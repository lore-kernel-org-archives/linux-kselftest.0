Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176998;
	b=EHwFNq7jWZQGvi2pEk4IDEgj71CDEbLkHge8XjhMT1RMuepzJvXNdaZJiqOPV0EOpKhR
	 Q1mkfHMmJJhveLKKsRjYzBlZWzPvu/EUOXErF3oCV31edGNAD6PnjDVulXNwnfMKlBHEL
	 inhF803svCwv1vbzaShyGIMeFiuKqFWB7/gkyZK0hn//tqumuzMkRIvZyXHfNT15JRD4M
	 n0BAegbQMCJFUJJ4Iq3MJvDBz72jCUrmjvJq5J5ETCSGQcTJPxxHDt0UwkzE9a4ueTH2Q
	 +SsKF0uWqo8s2tdKo359nvLgqBo16JGI1NwwBg/0uV014dLLxDOj0gmLgzwJ6C/g/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eX6DZVDLuH2SoeQsMpXTcFC4diSMmvfSRksdAEw/qrY=;
	b=yFaDOnQHeyV5/IP87NzY7ZRnj+7mHDsXtz/0QfA1WV9brF7lCuJ5iopZznncKhiKgoH1
	 Aap28o/sKiv7Fone7X2N4r3c6/9lf7zANf7xKe34ntvZiq+QL1qix8tunrdRPCKU6cpRR
	 v4pAGhRxVBGhIM3mlSENSD4f9h5PsJyEaJvKQDB1royo8zdRyD1bNPqhyM7l2AQSKTZm8
	 7zPeGWCLr42yiQ7vkD0adHZ81CErAZdFa4i7XRxVnywhT7Ai/z0JQc0HBx/F3A7YTCEX3
	 iRtHE4HqZMP0TRqGMr13JtxUKoKIVbYTXkGOSIkyp9vVFGOUmtep4NQQeKZWFaxFlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AA/Q8I4/";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F4F606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 05:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA/Q8I4/
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1ca3adc79c1so99925c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 21:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176997; x=1798781797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eX6DZVDLuH2SoeQsMpXTcFC4diSMmvfSRksdAEw/qrY=;
        b=AA/Q8I4/o3MqbbbxSQSuFdLPRRjmEjjOvHm+yozS6avPIGi5BMV93ptpD+PxF2DxJE
         yu9SLQwcoO6wxB/60ZxOx1nU64zhOcbbB8dBoPTWLRQvr4IF6NQqSBEQD6MM8Vur/qIy
         hz6LAszwn2I4LcRfQm0MFfTz7InVZnYmsv6B6/DOEehJUsQ4FEKgnZcyarnYlte5mLD8
         183pFdi1/YrRKho7IcVj7gkJEHf4IsEWqyJrRr0+9PRq2xN8n+EBaZPNBJ8qdgiKTeOQ
         c7evrKEzbtgdxU1IypcmjWguTxFF6L0sUblEbJeNqQq19MyRNN7wOkVtWvYZ+/LxwnYp
         mKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176997; x=1798781797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eX6DZVDLuH2SoeQsMpXTcFC4diSMmvfSRksdAEw/qrY=;
        b=PrC5dI3nRaWE/EYaYA2RqbgjMD5zFsiNw2KChv+s3kULm6MqchXRQjKWLvqSt0a/A8
         1lAbd7mfBZEerCYf7GOxgOy62URwgZdnWDnw2u+MyPAWzf5LoGkKKCqBYrn31iRq9NYT
         asOjgrP6ROX0l6v0FxrdhOtjjDQZH27SitpLTJWFU5JoSNLmr20cbxz4iJvST88jwhZ4
         uC8QRGYgcPCmEpMB5KBbPloc6HO2jHhr+1Vi4WbhmSb01FbtQjlSEmHitr3Iqsrr6QXL
         vP1wrnu59YgbWzOSfLqU4tP1YrMOw8pIYKUe44+NKkYVZ6Fx7WYIBlpZRP1tg9bCH0Ea
         ByiQ==
X-Forwarded-Encrypted: i=1; AL+hErFmuFXSfkztvtbLJcOaSTg5iBiCGlOAB5a5moPzUOKknQwbMwCUvgEBflEqn3+gWt7yC9a6gXKi1Sv2kOv04FQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvO77M4uRGBi7xksxCHGUDtyAnWVDXZ2ORlSHFDzaRD4JEMpUn
	jWXFuLo106k+whyW1+9jswWVC1ZCr1PfD7u0B7CJpWCYzFvwMsSgFJBI
X-Gm-Gg: AZFdTZfaFaMDwPSB+G1GclkK/xtxFbKQFHvSJN27L0+oviU5xzdvIsxhzeFUMK79ppD
	jhfBE7ivpF+i8fKe/3Y+lgFnUgXnlscK8mw247NK3JzHJlMzQNBcsQMwDPgZO33yxyBreITX5zy
	UK0ibSsMmsha6OEPZqIoJYxO8JOiIF8rMNpD7nEbKLS31IhFLmmpsiwQ5h7lFjel6J8Zb0Oiquz
	7P3jXtHKPmz8taKl3GEp3i701EX6nfe/MAb+PFgByBxVwDfsVg/5M6YHhQhWMWQ8MHP7lXDSdqj
	slg2RrQbpoblVyGgAuXML64o+jpllLC0ykeGjge4FtSnzYCYHcGRZM38Rh00/DdMwyNxn9cDu9M
	gLCWGuxDpSiyxrO0s7gXBWOeIut/xalqtZk4wSRbNXhp1I2tM1PsL9PdQxXlGKVj7x1rGYnaOFL
	Fm4GweANrdl+TuY6v5cT9ru4eIYrJO8vFeAR8IXsxgHSY51pZL6ldJoB6xD+9p53E/KRnMCeD7p
	YFmGmiTZAfCJiboRBIM94WvUTdmBbClgJwrVOBec7nU/x2nb101V36mMKlbJIeQbHo1NQL/y/5T
	JKScjOBNveo/Hrv+mTVen9f5wCW3Rf5E6pBk5bYvGx0FzEXe/3j1v3sq7FFQ22EYqQZUAtZdu2J
	Bxmq4O+MkyjpaHPdx
X-Received: by 2002:a05:701a:cb8d:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c9b96ce48amr12927374c88.2.1798176996959;
        Thu, 24 Dec 2026 21:36:36 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8839:22c:d5f5:895d:c31:3494])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm54190440c88.13.2026.12.24.21.36.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 21:36:36 -0800 (PST)
From: Tuhin Nandi <tuhin.nandi427@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] KVM: selftests: Size vCPU stats fd array by number of vCPUs
Date: Fri, 25 Dec 2026 11:05:14 +0530
Message-ID: <20261225053514.44646-1-tuhin.nandi427@gmail.com>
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

Allocate vcpu_stats_fds with max_vcpu entries instead of max_vm entries.
The array is indexed by vCPU and is reused for each VM, so running
kvm_binary_stats_test with more vCPUs than VMs writes past the end of the
allocation and corrupts the heap.

The default configuration isn't affected as it uses four VMs with four
vCPUs each, but passing the number of VMs and vCPUs on the command line can
crash the test, e.g. with one VM and 32 vCPUs:

  # ./kvm_binary_stats_test 1 32
  TAP version 13
  1..1
  ==== Test Assertion Failure ====
    lib/kvm_util.c:2398: false
    pid=89 tid=89 errno=9 - Bad file descriptor
    (stack trace empty)
    Unexpected SIGSEGV (11)

Found, fixed and described with the help of Claude Code, an AI coding
assistant.

Fixes: 47d1be8a78fb ("KVM: selftests: Verify userspace can create "redundant" binary stats files")
Signed-off-by: Tuhin Nandi <tuhin.nandi427@gmail.com>
---
Tested on arm64 only, in a QEMU TCG guest with EL2 enabled, running
an Ubuntu 6.8 kernel. With the fix, both the default configuration and
"1 32" pass. Without it, the default passes and "1 32" crashes as above.

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..e0b8d48b1704 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -220,7 +220,7 @@ int main(int argc, char *argv[])
 	 * Not per-VM as the array is populated, used, and invalidated within a
 	 * single for-loop iteration.
 	 */
-	vcpu_stats_fds = calloc(max_vm, sizeof(*vcpu_stats_fds));
+	vcpu_stats_fds = calloc(max_vcpu, sizeof(*vcpu_stats_fds));
 	TEST_ASSERT(vcpu_stats_fds, "Allocate memory for VM stats fds");
 
 	for (i = 0; i < max_vm; ++i) {

base-commit: dac9b004693f68b02a2848ead4a70c190233fdb2
-- 
2.43.0

