Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363871;
	b=5CBYP0iPiDPESGeMBuRNV4lrWRzwrcltDEHJc2vYuVCHOcgKKx/WnQovYYV4HB+N/PFF
	 wokTuE5LTIAnYVYb+IJCf41V+qqf49ZXYoW8fxzsX/a9nFHpsk6NpmVasVf6bL67/QYOs
	 5dWK2gKcM3PsW76uiD5YsNyWPZSg6POYHhj2k+o4caFsaOwTPrtCiyUndPYEYesyRposb
	 X5QSRiM7g+hpUFPhjKa1EHhfX4phStbdc/LenCCLszy/vp1ZLxVEMWyZKz0i2viIsYr5R
	 +hMykliN9qTyC5tZIcPq/6oGMJhnNGJOVIosIaL552FrSUvXd6c1WBc+k0nDaQiMo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
	b=NImKfN31KU44Z8QNC4BaBkm0Bn30ptJdyrS96julItSN1KmZxbvgktPVxwP1SwmuAIEG
	 tp5SPqIUAmntqD3u7hKqVyAlLnzTOG25MA4opTBpefqB9i8mpCD8MZbTgBPCLaF8QjErX
	 lcNa9DQDhUrWsP083WmUnkcJw+ZrWrqeAzkJVI6HZG6RgqdmKgbct7KOrsAGIPu8ezRCr
	 PygO6rCgkvTIQTh9QLqdiW60nnWon3ixbJh1YILsLVXd2erZ1eEDxJk6gygrOtDykaDAc
	 NDf9EENDKnw95KP7uHTQmiu4q2DL+ya57JVHfrgSu7hmpuhpkSIPEzoKmoTz9QbvF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB88760A2617
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB88760A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e3b22e971so759720f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363869; x=1797968669; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=g0Dnfo85oLD1LjOQlRXIbVc33a7VhtMpACpzK0uEiX9CbZhUWJz9KdT9YBOhHIoWiK
         37Z1jroL6Zd4kVhDfi5ZVPEOlfh7JM6cDSkcVOcutsDAx7xE0CE/tlEz4G3p1+PjPu7n
         XqHDafOxFJmCZ+/Vxa0vFKb6A0KJkqRtPHLLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363869; x=1797968669;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=vYPL15q347dAz+X1XfFN3nMHAqkYWLfh8epnhqFgzqaSXbF+QWrr0oUfRcpsSS1xme
         i/g2TSwuwFkpDWJD74BYltQsgWFRMWoxn6H02LaUBZHb1xelmTvb/uhub+63imiqgPx4
         UycqVSiB/77CrmXtvlqHEfxgxu2Lnni/ZwL3FdzwoImY1SPv336uGzCK1UovOe9cP7Y8
         l2FZilYhMKPXVSbRxb478fgK+VFUdyd3Ul2lwpDzC3/oqlmzpwcd/bTfybsiHxX54lYD
         3udE4uF7A3cOSTZnl1IF33LvAdGGbBDcb+YuqFiIE6QkWlYYtFHowmaYKFC0xxcq+LVq
         GSgA==
X-Forwarded-Encrypted: i=1; AL+hErFTt974QQNb3oi9KFoevKAdo2hp3O3htpy8v0aGF3+Z8nTYqDHM7VOWOXH0zdV/DeoEMainvK+k9Kk1xiwnerU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNfYK2ZzZ6bKRLBBxdsxTBBM5duavpH4/Km2WeCpns33dr9Wrf
	VS/nWXCBPEZPrX1mTXtd9g5PZrAwEWmtcOSZzN0meuJxqeHtawZpZUVJvd6yD0qeF/8=
X-Gm-Gg: AZFdTZeVWc3jiWo1yxEjktMIOzu+HAReUgKDyqfzWICluWo73fmvupuMdSMYw7K2ige
	HDOiSYiOa0ZJpR2dZA2wnOd6JuEcbyd/1I7MZUHNXRK75MVIcGF/BxufWQUri3HDT0fTNrn6iBa
	5rngpj0xiAqGqPPsMPI90NHqyB+H0xy8hey8nKOXb+Vg518kKk/nfHlZhe3uuglMQjpjRiXPTn1
	shFD27bJYSwzBRPcMERsxICe6EZ4HDYc0NnNiMT64tZoWcNYdkB7zwmPuhussC3xQ1smhBihXGd
	aiQdmIL8srmIaVycsY/sHX1zwWBoyNq81OWeAd2e6rYK/yzBo8xK1yQk5cgrutowFPQ8cTRTsYe
	XXwSnklxDF2zPQ6qrq44V5ejbTfurhyn0PPMl4clrkav3D1FgHlwPZqzW7NZkkRrHLaVI+jBVQH
	gPjG1AMW/QJsGdkntFIRygn9dpN2dzT5ToHWmJ3S8zQkPrnrKFq58OauulcNpX2rT8umIpW7u8c
	+O6jybonngDOcRm87x/3bAZM5qyYohhLkudEnLvReM7fm/id7MO6HphyXjKdeR1zutJ3y1ce6kr
	OPwCNQtNaj8iTyRNd54wHYSHrco/kKt422V+FnhaKgU2tQI/0hdgoar+PMZnfuzE6B9uCV1B2K5
	1V6ohX09hFBpIsCe2lVvFGfFdxf1dxS3tUAlwDXr3y4SXXLxC7XxKUNs8jBe9pz/e8Euh3kEElY
	gcXJyZ2P3cgmLV2xJqrecggB55PzeLyo0oJlo3LQigO8KOTSP8LD8ZaID5pXT2B+s7IDzNdge4m
	JbkuqK/orUItD5dcCJDyX4iSJV0v2Ouez6qL90oyYbX
X-Received: by 2002:a05:600c:8b5c:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd92d0cd6bmr4815735e9.7.1797363869253;
        Tue, 15 Dec 2026 11:44:29 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm511358f8f.28.2026.12.15.11.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:28 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:26 +0000
Message-ID: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 4/4] selftests: netconsole: check that targets get
 distinct console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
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

Add a test which enables two targets whose names start with the same
seven characters, reads the console_name of each and checks that
/proc/consoles lists that console exactly once.

It fails with the first patch of this series reverted, when the
console is still called netcons_<target name>:

    # ./netcons_console_name.sh
    FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B_alpha 2 times

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 2 files changed, 55 insertions(+)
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
index 000000000000..ce6bff4d5461
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+PREFIX=$(mktemp -u XXXXXXX)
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
+for T in "${TARGETS[@]}"
+do
+	NAME=$(cat "${NETCONS_CONFIGFS}/${T}/console_name")
+	NR_CONSOLES=$(awk -v con="${NAME}" '$1 == con' /proc/consoles | wc -l)
+
+	if [ "${NR_CONSOLES}" -ne 1 ]
+	then
+		echo "FAIL: /proc/consoles lists console ${NAME} of target ${T}" \
+			"${NR_CONSOLES} times" >&2
+		exit "${ksft_fail}"
+	fi
+done
+
+exit "${EXIT_STATUS}"
-- 
2.56.1

