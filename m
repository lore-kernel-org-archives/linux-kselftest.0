Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414517;
	b=bkd5MjPFI4iFsLBwFHPMVft0iUtGLmYXA+3a1aIiQ7YwE2tSdiqV3+Av+XiYqsJ0YTzu
	 7zTvJspkgCICyDYemUWM8y1WgJumbMgA7oQhbpvH9SFz2Xi+meL9tmKHtxEfSqHQlobOl
	 jYbuZ87i4GeFgjS3dE/EiTWj231EDyRmK7awuBdYcVRAcDT22kJ1bfb38UA1g2oD+ARKq
	 Hodbn2IrKGIMewkGCmiUHHk/ef0YOqUblVk6CI0ke15Vo6xNxjWa4mCsj7liuRVIAH7yR
	 W5DLQJMQ5fE8lCb7PoYNnLgqtzmb6fagXkrr2JchOo06/INowSaBa7VjbFtwEvZtkCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
	b=uMYQ0KN3PA2ds9EUz3iyoz74QiiHJ9FmR1LNmMgfGRwYTbuAaUuM4n6IUbq9mOME+DJL
	 bxKsgRPJrMK+OrWfvKQrkRMqExIpalBNPTYeRTrF6IU0rg3s1wBmdZmmnXIUGkaM+b5i4
	 6cOC5OfAIIZeDLnKLm6bJeN/+MFkZ6L2qjjWXSIN3koE9nhCOf597cTHEJEwrMTiJW0d3
	 Tff+x9qF4/5tn1QU5FCQJD6s+r/2IBBZU9YQ0TQHWBxLThNoxOmiNnZykmgwFZCBIFk+6
	 F9AMUwuKNzJTNa7/Jt8wBHeSr1OwrzCPVZylrKElGVdcbuiBk9+HlWc5mChUHI+vkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZEnIzGjs;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E21606A333
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZEnIzGjs
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so10961827b3.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796414516; x=1797019316; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=ZEnIzGjsH/pGvdiAKlpXrJ6ShZazVXTwWMV0Qq4fPBIlIpASNBi8J0YrMnq1SJth/O
         7js3a32lH6u9oMEnYmOFkMheqplShM4zeUDFbAzUqixpk0+PUJB+DPPb0YFCD15jn57l
         QJb3EmBAKRuqOjXMBqVFw8QI9C48bgz7pyqUI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414516; x=1797019316;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=ZwCHkPCDaHwc2kmizudaSpv0T4Bdc44xoQ+uAAnA72kwqXevGxYjRmft5qLx2TIiPZ
         tpRonkVKVsbOTjnD8thDPOu9gyalXOenrUjofJMKL5189sG5nBemlHk7tB6bQvWhy2qy
         M8wXmxtLU/dkOoOBatBQLAQcJjNkkI73dl00P0E1L9gSlMstCb5ecUaxRshMUb90eW+h
         daPA+Di0WiBm8vil6yjIBjIM+aGFiT9T+sr5bE7Dr7zNK8uQdvH4qzwfEn+AjNHWYoCz
         VqNp4GVf98TeripIF9gJz/j8J85AlVOdKwbV4Oc9XzG/vcU199Ix59BV2oc7hYRMi06i
         dUCQ==
X-Forwarded-Encrypted: i=1; AL+hErFRHKfKqc1Mtwm0ydkXaYEfoBfze2eKvEpSed+niiOkVivUch3x6DLHokPaan2d4fZPqlVT8/FZwZ7IyQdnISM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ0TUfVY08VX1TEnfU/XO8fEQuIefxIV/qBJfZ46lfeT5PCvs6
	S4r9Gpaywu+ryWpXDunoPTXJaEZvd8mrb0BVGZCFnXb4/DeR0gmsp7Ng7Hr6hnozmFs=
X-Gm-Gg: AZFdTZe9qx46BGTc9e237ONcvP9XDx+7ANUGSNl6Q61B2lT8e+eDBr/LqUXjNa9cQSP
	ebEkVakYv3t1DlFnuo+tU3P4A+V4H7WPSoskBMR+9vqOGc1kZ48gLSPWv7GVVOpBSpo37UkzFxe
	Or5QQbTBYq1vbJm45qfLRWGbnlIBG1TWA2S1BSmimmeP75zgohwF06Sc4mI7sf0nlG1kkDMtJay
	FfBgmo+8uzrdyWOzXQ1/o10kwCJZC9F+MjqjiwPQNaYmNCNKPlPck6Rfotq/ca0FVAMDIsOjzv5
	wH3U1Iyh0jK9ogiuMwmhiP9BdlteVr9i1Zi8Cz4fUzR84sKfr8KzGouX8+W9Hmza2lUDeTq7rkl
	borz8Nvz9cGQ009+yX5Ulzj8NG+W4PsFpjqyk7CFwy/ttjgOzKbfwjB/hHZWQJhkC0iwkfI/0UV
	opzE+kkVhIhrIaY1CWA0sFqTwRMn8NzVMFSrLxYqWCwQCBSUCyiGxICp6wBxiJlNw80A57sWT7I
	G3jsPVOXVptYFgTQi02FzhepQdjOH3LwFJ1CoqBs911kRVulpUetGSJsMauM9AMxXbrj5MKFN+0
	YBjhkXuEk9VojLyLUcI3sWbjcOdDT8B17UlD3xwmq0uslgR4RlQou2qGZ86jAWzJFT3I31gRkyW
	N2wEH1c4G5x++MtYNTRn7jF4zk7hJidmUxaXoFMwUHeNbxxDwqaCRdnz+AjIpB/2/rr56JccusF
	8atzTAEM2nx7jiVRpczPIJl5yMMl1kM3BGNzlOcpPTmbm0UNm8eNfkRWdb40QphAUyGY9ASeFKF
	XmmDvVkCBMI+DeRmESZf64=
X-Received: by 2002:a05:690c:3008:b0:8b2:edd2:453c with SMTP id 00721157ae682-8b660d6bde1mr17147787b3.32.1796414515830;
        Fri, 04 Dec 2026 12:01:55 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d567b0sm14346517b3.20.2026.12.04.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:01:55 -0800 (PST)
Date: Fri, 04 Dec 2026 12:01:53 -0800
Message-ID: <7fd87b4bfe8ce69ba01365405ab9fec80753ad11.1796410817.git.chris@chrisdown.name>
In-Reply-To: <cover.1796410817.git.chris@chrisdown.name>
References: <cover.1796410817.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests: netconsole: check that targets get distinct
 console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Add a test which creates two targets whose names start with the same
seven characters, so that netcons_<target name> is cut to the same
console name for both, and checks that /proc/consoles lists a
different console for each of them.

It fails without the previous patch:

    # ./netcons_console_name.sh
    FAIL: targets 9gqXFYF_alpha 9gqXFYF_beta share a console name in /proc/consoles:
    netcons_9gqXFYF0
    netcons_9gqXFYF0

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh

diff --git a/tools/testing/selftests/drivers/net/netconsole/Makefile b/tools/testing/selftests/drivers/net/netconsole/Makefile
index c7972a40babf..0a689d75aed4 100644
--- a/tools/testing/selftests/drivers/net/netconsole/Makefile
+++ b/tools/testing/selftests/drivers/net/netconsole/Makefile
@@ -9,6 +9,7 @@ TEST_INCLUDES := \
 TEST_PROGS := \
 	netcons_basic.sh \
 	netcons_cmdline.sh \
+	netcons_console_name.sh \
 	netcons_fragmented_msg.sh \
 	netcons_overflow.sh \
 	netcons_resume.sh \
diff --git a/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
new file mode 100755
index 000000000000..28a3f17f560d
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,70 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# This test creates two netconsole targets whose names start with the same
+# seven characters. The console of a target is called netcons_<target name>,
+# cut to the 15 characters that fit in the name of a console, so the consoles
+# of these two targets get the same name and only the index that follows it
+# can tell them apart.
+#
+# The test checks that /proc/consoles lists a different console for each of
+# the two targets.
+#
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+# The seven characters that both target names start with
+PREFIX=$(mktemp -u XXXXXXX)
+CONSOLE="netcons_${PREFIX}"
+TARGETS=("${PREFIX}_alpha" "${PREFIX}_beta")
+
+function cleanup() {
+	local T
+
+	for T in "${TARGETS[@]}"
+	do
+		cleanup_netcons "${NETCONS_CONFIGFS}/${T}"
+	done
+	do_cleanup
+}
+
+modprobe netdevsim 2> /dev/null || true
+modprobe netconsole 2> /dev/null || true
+
+# Check for basic system dependency and exit if not found
+check_for_dependencies
+# Remove the namespace, interfaces and netconsole targets on exit
+trap cleanup EXIT
+# Create one namespace and two interfaces
+set_network
+
+for T in "${TARGETS[@]}"
+do
+	create_dynamic_target "extended" "${NETCONS_CONFIGFS}/${T}"
+done
+
+# /proc/consoles starts each line with the name and the index of a console
+NAMES=$(awk -v con="${CONSOLE}" 'index($1, con) == 1 { print $1 }' \
+	/proc/consoles)
+NR_CONSOLES=$(echo "${NAMES}" | grep -c . || true)
+NR_NAMES=$(echo "${NAMES}" | sort -u | grep -c . || true)
+
+if [ "${NR_CONSOLES}" -ne "${#TARGETS[@]}" ]
+then
+	echo "FAIL: found ${NR_CONSOLES} consoles called ${CONSOLE}<index>, not ${#TARGETS[@]}" >&2
+	exit "${ksft_fail}"
+fi
+
+if [ "${NR_NAMES}" -ne "${NR_CONSOLES}" ]
+then
+	echo "FAIL: targets ${TARGETS[*]} share a console name in /proc/consoles:" >&2
+	echo "${NAMES}" >&2
+	exit "${ksft_fail}"
+fi
+
+exit "${ksft_pass}"
-- 
2.56.1

