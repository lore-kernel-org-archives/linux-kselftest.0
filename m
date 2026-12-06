Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595462;
	b=bUmfqY1b4+1ev7UbJ9rwwphE9b33+SZy1iXGeCw4DVhgu2YTu8Oa7+L0n0HR9OzpYA+k
	 u755Gg6JvDwu6pkMmY/ZiyIbGZfzCAmAUa32gIMuqIIjWOh730k8gzXc3Vub8MbkBR3L0
	 M0y9eeiNdw1IgBgDg/VMmsToZhHORKNTBR2e1VShefV8tXiNQSW9CexNbSGFdEqV/h9uo
	 NoF0Nb4Nz0+xROZFL9b4MgzwZAz2ssNGhnaPol2fMYj9f2Ev1nekYRqZlSXqducW+OPwC
	 keE822M2Gy6KbQ7UDUjIfDT3vz7P9HVQ0+G/CI1YmgkJsE1ej/cmY3HlVhrI4F4eJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
	b=ty0E5wvFs7O+E6OAWKkdS+119BJRIzlkFQ8FVdZRx5kdqVxS0UUeN1NKDy5GzfD7Xiu7
	 7c1/1/bR4nSFlUBNC+eNtE5HgdA3FJSLjE1Fmch+5RwjiJqjNhw9y6q4IDJFkf1RyZIZ8
	 f4cRtI98oqi5Aw4l187xlHTPgY9XJS024BLiwD22+NNfsZWOF145YSiSg5GAnVoLzFgZy
	 Ek3O34a37iypDZEXm5M06ulM4vI4PKugGVz+iz8+oH1S26mj8MyZZc4H9flKNUzYwBRpZ
	 5U9RiSb3wveWUBau/BR/O1C7B43FgW994zF4c9x+N6W/5LxwkkluEI8dfuxnk04FZgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TPcB8Exw;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480A3606A687
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 22:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480A3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TPcB8Exw
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5981c4834so23423587b3.2
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 14:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595461; x=1797200261; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=TPcB8ExwBEKLm1dkFwIHVXb3sS/6Uv+HqxAAN3kJxUFwWqm84B32YL1ebsgT8uAR35
         aPJ54OZ6feNyrmfE4cpBlT1CMEIOtPOU3O+IjgsX9XsrtWJCsYIYFnYhBMQlVV/QwIy5
         0HrBGBTb/SDq1q2ufFUQfM8FxJ/OS79RltwyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595461; x=1797200261;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=JN4HRlgj34Xr/UXryK4FtygCkuWF3k7vcyL7lKXcntOoaEYBRZaFrjgp+XNFVq7cw3
         Efm3qNf1srDR3QXSMHWp5jbxP+6JNQTF/3rS6qiHiU0BpkjMCj5M7eYLDddamVyGtynF
         3HsgKFJz7EaXzKv9L1r+KEhvB0YkuRAyRBrTjKoBKW3o4g/D5MoEFWu2aHkmmjDiD8Ox
         odm70+OoMbiA9TjaZJbRJsI+myfbfFv8x61nLK0DAsSePCHMAMnbqEebQYxFAJymmShX
         aiuLehnywFJDE19+G4qYGpoFISguA/Thr1kPdirASKH5pRrYA2jfQ3ghqnW/w+1JCtCg
         e/7A==
X-Forwarded-Encrypted: i=1; AL+hErGkvxpky4rwOyXOdwK/LfrpYbZiDT8brBc9XsU9S+rc56BFIo2mZXHAI4GbzkCI9pgCRRL9JxqtU0wnAgr1VFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN/QzbKN6MunxxilLLucolsqhgXoDM4AooyVenWxMyAx2Habr7
	Q7Qm4AsaEqtxAn8XYu1UFdio7+ySTIfRWdnGmm3QLkGrEsn3B260j+fTITqOc2giDYA=
X-Gm-Gg: AZFdTZeeS5qvSFE04BLk4dprKKKDHSwa1CkJfmSioDOrTAcWWMgRZggS75kUOz3/hkx
	YyGCDyI3HjcwiYJKICcoF71XfpeLbbNHnixk7+Fm1JFCIjcjPnpsGzMnKXZlxfHwqQ8MYTyhV1q
	zdZyJZ86FABw9AJvIiDC5YECtVEIOgx9Gc+OATjpCN8VMzGM9GmulVYRGhsH7iKqQ92OpolMbIm
	HXvy+BedUpxNTt1ySMHm8tHS3RT90zUSEAxQab/VdSR9SXrHExXLkfnDOGayL22r9L8RS6prPXr
	5a6KvdSBzSdJRBifmAWZ/4eRCRxiCKrv+3XYhwLh3SmQaxVJczjygMhBGI3h7ynXTra6qV/+76v
	MY7k0AXjj2oitsdtURdpn3H1wozzWlEUERRikTNDq2rEFy81xnBEKpDESDAhvSZrUTFxssXjFos
	oYudu7WVMkiNMfvFuvVb2Kjtd/FKu9F3ADOMKYx/ookMbs1EU8hkbYW1rWL7axyWAi61HdmKo4y
	f4OULQZqFPUcIoIG0FNoU03aZTGlUkovStoIFGqdedQjXfUe/zOEqtouJjnqmgyiE2T+p+FMCKc
	jm/cquKW1MhSZHTRKgljUoUyGRdS6jEemQLwXFY01NJQTks4re1UtFtHT9xYEScSlyczytgsnTP
	ieZKwmJeFHyBxavxsw2Fe2ToI93MfQF2+SvX7xG2X7RZvMh4gYpd1IyeeveMlnIkoRu143U0c5V
	fwRFJQ7B6PB1wArqVLvCxYGs3wZIhAzbiKQkoRzZ9h/1uAIMm8yds2XLFP93n53HuJpwZZvYAPw
	hngkiPSM8+uStDr2pSiqFpq
X-Received: by 2002:a05:690c:60c6:b0:8b4:ed65:1f43 with SMTP id 00721157ae682-8b660e0243cmr37841867b3.66.1796595461071;
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm37586217b3.2.2026.12.06.14.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:40 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:38 -0800
Message-ID: <aca9de370a5c969e04b17d89eea5e51dd0cae0ee.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests: netconsole: check that targets get distinct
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
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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

